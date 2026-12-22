## 0.2.0

- Implements Unicode MessageFormat 2.0 as of LDML 49 (UTS #35, Part 9,
  revision `tr35-79`). The specification has no normative change since
  LDML 48.2, and the API of this package is unchanged.
- Moves the plural rules, number data, and locales to Unicode CLDR 49,
  which changes the output for some locales:
  - CLDR 49 no longer ships data for locales below its Basic coverage
    level, so 114 locales are removed, such as `an`, `co`, `gn`, `ht`,
    `la`, `ny`, `ts`, and `wa`. They now format with the data of their
    parent locale or of the root locale. `ady` and `kbd` are added.
  - Plural categories change: `gl` gains `many`, and `tg` and `vi` gain
    `one`. Ordinal categories change too: `af` gains `few`, `bg` gains
    `one`, `two`, and `few`, and `es` gains `one`. Messages that select on
    these categories may need new variants.
  - Some number and currency formats change. For example, `gl` groups
    digits with a no-break space instead of `.`, and `PKR` has two fraction
    digits instead of none.
- Resolves a language tag that spells out the likely script of its
  language, such as `de-Latn-CH` or `ja-Jpan`, to the data of the locale
  without the script, `de-CH` or `ja`, instead of to the root locale.
- Passes all 461 test cases of the MessageFormat Working Group conformance
  suite, in the copy that Unicode CLDR distributes at tag `release-49`.

## 0.1.0

- Initial release, implementing Unicode MessageFormat 2.0 as of LDML 48.2
  (UTS #35, Part 9, revision `tr35-78`).
- Parses messages into the specification's data model, reports Syntax
  Errors and Data Model Errors, and serializes a data model back to a
  message.
- Formats messages to strings or to parts, with the bidi isolation
  strategies of the specification.
- Provides the default functions that the specification marks Stable,
  `:string`, `:number`, `:integer`, `:offset`, `:currency`, and `:percent`,
  with plural rules and number data from Unicode CLDR 48.2 for every CLDR
  locale.
- Accepts custom functions through `MessageFormatOptions(functions: ...)`,
  which the date/time functions of `messageformat_datetime` use.
- Passes all 461 test cases of the MessageFormat Working Group conformance
  suite at tag `LDML48.2`.
