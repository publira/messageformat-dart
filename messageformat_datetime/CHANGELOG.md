## 0.2.0

- Implements the date/time functions of Unicode MessageFormat 2.0 as of
  LDML 49 (UTS #35, Part 9, revision `tr35-79`). Part 9 has no normative
  change since LDML 48.2 and still marks these functions Draft, and the API
  of this package is unchanged.
- Follows the skeleton rules that LDML 49 changed in UTS #35, Part 4:
  - A weekday with a time uses the locale's pattern for that combination,
    so `ja` formats `0時 (土曜日)` instead of `土曜日 0時`.
  - `hour12` keeps the hour numbering of the locale, so `hour12=true` in
    `ja` formats `午前0:30` instead of `午前12:30`. The locale
    `ja-u-hc-h12` still asks for the latter.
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
  - A few patterns of CLDR 49 that give wrong output, such as a Bulgarian
    one that repeats the abbreviation for "hour", are corrected.
- Fixes some times with a time zone: `zh` separates the offset from the
  hour, as in `GMT+9 0时` instead of `GMT+90时`, and locales such as `ug`
  show the day period of a 12-hour time with seconds.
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
