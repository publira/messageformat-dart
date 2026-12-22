## 0.2.0

- Implements the date/time functions of Unicode MessageFormat 2.0 as of
  LDML 49 (UTS #35, Part 9, revision `tr35-79`). The specification has no
  normative change since LDML 48.2, still marks these functions Draft, and
  the API of this package is unchanged.
- Moves the date and time patterns, names, and preferences to Unicode
  CLDR 49, which changes the output for many locales:
  - CLDR 49 no longer ships data for locales below its Basic coverage
    level, so 114 locales are removed, such as `an`, `co`, `gn`, `ht`,
    `la`, `ny`, `ts`, and `wa`. They now format with the data of their
    parent locale or of the root locale. `ady` and `kbd` are added.
  - The default hour cycle of some regions changes. Argentina, Chile,
    Paraguay, Uruguay, and Zambia now use a 24-hour clock, so `es-AR`
    formats `09:04` instead of `9:04 a. m.`, and Rwanda uses a 12-hour one.
  - Some patterns and names change, most often those of long dates. For
    example, a medium date is `15 Jul 2006` instead of `15 July 2006` in
    `en-AU` and `2006/7/15` instead of `2006. 7. 15.` in `ko`, and `en-IN`
    uses `AM` and `PM` instead of `am` and `pm`.
- Requires `messageformat` 0.2.0, whose locales are those of the CLDR 49
  date data. With it, a language tag that spells out the likely script of
  its language, such as `de-Latn-CH` or `ja-Jpan`, formats with the data of
  the locale without the script instead of the root locale.
- Passes, together with `package:messageformat`, all 461 test cases of the
  MessageFormat Working Group conformance suite, in the copy that Unicode
  CLDR distributes at tag `release-49`.

## 0.1.0

- Initial release, implementing the date/time functions of Unicode
  MessageFormat 2.0 as of LDML 48.2 (UTS #35, Part 9, revision `tr35-78`),
  which the specification marks Draft.
- Provides `:datetime`, `:date`, and `:time` as the function map
  `dateTimeFunctions`, to register with `package:messageformat` through
  `MessageFormatOptions(functions: ...)`.
- Formats with date and time patterns, names, and preferences from Unicode
  CLDR 48.2.
- Passes, together with `package:messageformat`, all test cases of the
  MessageFormat Working Group conformance suite at tag `LDML48.2`.
