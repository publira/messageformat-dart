#!/usr/bin/env bash
#
# Vendors the MessageFormat Working Group conformance suite at a given tag
# into test/conformance/message-format-wg/.
#
# Usage: tool/vendor_conformance_suite.sh [--cldr] <tag>
#   e.g. tool/vendor_conformance_suite.sh --cldr release-49
#        tool/vendor_conformance_suite.sh LDML48.2
#
# With --cldr, <tag> is a release tag of the Unicode CLDR repository, which
# distributes the suite in common/testData/messageFormat/. Without it, <tag>
# is a tag of the Working Group's own repository, which keeps the suite in
# test/.
#
# Only the suite's directory is copied, together with the repository's
# LICENSE, which holds the Unicode License v3. The specification text (`spec/`
# in the Working Group's repository, `docs/ldml/` in CLDR's) is not under that
# license and must never be vendored.
#
# Moving to a new tag is its own Issue. After running this script, update the
# pin and the expected case counts in test/conformance/manifest.dart; `dart
# test` reports every file whose count differs.

set -euo pipefail

usage() {
  echo "usage: $0 [--cldr] <tag>" >&2
  exit 64
}

repository="https://github.com/unicode-org/message-format-wg"
description="Unicode MessageFormat Working Group"
suite_path="test"
arguments=""
if [[ "${1:-}" == "--cldr" ]]; then
  repository="https://github.com/unicode-org/cldr"
  description="Unicode CLDR"
  suite_path="common/testData/messageFormat"
  arguments="--cldr "
  shift
fi
if [[ $# -ne 1 || -z "$1" || "$1" == -* ]]; then
  usage
fi

tag="$1"
arguments+="${tag}"
package_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
destination="${package_dir}/test/conformance/message-format-wg"

# An annotated tag lists its commit as `<tag>^{}`; a lightweight tag lists it
# directly. Prefer the peeled entry when both exist.
refs="$(git ls-remote "${repository}" "refs/tags/${tag}" "refs/tags/${tag}^{}")"
commit="$(awk '$2 ~ /\^\{\}$/ { print $1 }' <<<"${refs}")"
if [[ -z "${commit}" ]]; then
  commit="$(awk '{ print $1 }' <<<"${refs}")"
fi
if [[ -z "${commit}" ]]; then
  echo "error: tag ${tag} not found in ${repository}" >&2
  exit 1
fi

workdir="$(mktemp -d)"
trap 'rm -rf "${workdir}"' EXIT

# The CLDR repository is too large to download as an archive, so fetch only
# the commit's trees, and then only the blobs of the paths that are copied.
git init --quiet "${workdir}"
git -C "${workdir}" remote add origin "${repository}"
git -C "${workdir}" fetch --quiet --depth 1 --filter=blob:none \
  origin "${commit}"
git -C "${workdir}" -c core.autocrlf=false checkout --quiet "${commit}" -- \
  LICENSE "${suite_path}"

rm -rf "${destination}"
mkdir -p "${destination}"
cp -R "${workdir}/${suite_path}/." "${destination}/"
cp "${workdir}/LICENSE" "${destination}/LICENSE"

cat >"${destination}/SOURCE" <<SOURCE
The files in this directory, except this one, are copied without modification
from the ${description} repository: the
directory that Path names, and the repository's LICENSE. They are licensed
under the Unicode License v3 (SPDX-License-Identifier: Unicode-3.0); see
LICENSE.

Repository: ${repository}
Tag: ${tag}
Commit: ${commit}
Path: ${suite_path}/

Regenerate with: tool/vendor_conformance_suite.sh ${arguments}
SOURCE

echo "Vendored ${repository} ${suite_path}/ at ${tag} (${commit})."
