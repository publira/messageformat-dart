#!/usr/bin/env bash
#
# Analyzes and tests messageformat_datetime against the lowest messageformat
# that its `^` constraint admits, resolved from pub.dev.
#
# Usage: tool/test_lowest_messageformat.sh
#
# The workspace always resolves the messageformat in the repository, so this
# works on a copy of the package outside the workspace. Only messageformat is
# held at its lower bound; every other dependency resolves as usual.
#
# A release of messageformat can raise the lower bound to the version that it
# releases, which is not on pub.dev until its tag is pushed. That version is
# the messageformat in the repository, which the workspace's own tests cover,
# so there is nothing more to test then. Any other lower bound that pub.dev
# does not serve is an error.

set -euo pipefail

package_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
root_dir="$(dirname "${package_dir}")"

lower_bound="$(sed -n 's/^  messageformat:[[:space:]]*\^\([0-9][^[:space:]]*\)[[:space:]]*$/\1/p' "${package_dir}/pubspec.yaml")"
if [[ -z "${lower_bound}" ]]; then
  echo "error: no \`messageformat: ^<version>\` in ${package_dir}/pubspec.yaml" >&2
  exit 1
fi
lints="$(sed -n 's/^  lints:[[:space:]]*//p' "${root_dir}/pubspec.yaml")"
if [[ -z "${lints}" ]]; then
  echo "error: no \`lints\` constraint in ${root_dir}/pubspec.yaml" >&2
  exit 1
fi
repository_version="$(sed -n 's/^version:[[:space:]]*\([^[:space:]]*\)[[:space:]]*$/\1/p' "${root_dir}/messageformat/pubspec.yaml")"

if [[ "${lower_bound}" == "${repository_version}" ]]; then
  status="$(curl -sS --retry 3 -o /dev/null -w '%{http_code}' \
    "https://pub.dev/api/packages/messageformat/versions/${lower_bound}")"
  case "${status}" in
    200) ;;
    404)
      echo "messageformat ${lower_bound} is the version in the repository and is not on pub.dev yet; nothing to test."
      exit 0
      ;;
    *)
      echo "error: pub.dev answered ${status} for messageformat ${lower_bound}" >&2
      exit 1
      ;;
  esac
fi

workdir="$(mktemp -d)"
trap 'rm -rf "${workdir}"' EXIT

copy="${workdir}/messageformat_datetime"
cp -R "${package_dir}" "${copy}"
rm -rf "${copy}/.dart_tool" "${copy}/pubspec.lock"
cp "${root_dir}/analysis_options.yaml" "${copy}/"

# The empty `resolution` takes the copy out of the workspace. The workspace
# root is what depends on lints, which analysis_options.yaml includes.
cat >"${copy}/pubspec_overrides.yaml" <<OVERRIDES
resolution:
dependency_overrides:
  messageformat: ${lower_bound}
  lints: ${lints}
OVERRIDES

echo "Testing messageformat_datetime against messageformat ${lower_bound}."
cd "${copy}"
dart pub get
dart analyze --fatal-infos
dart test
