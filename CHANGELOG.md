# Changelog

## [1.0.0]

Forked from soap 1.0.2 and renamed to Rinse.

- `Rinse.profane?`, with `Rinse.detect_profanity` as an alias.
- About 6 to 8 times faster, with no allocations for ASCII strings: words
  that contain another word are dropped and the rest share their prefixes in
  the pattern, and upper case letters are matched without downcasing.
- Duplicate words removed from the word list.
- Requires Ruby 3.1 or later.
