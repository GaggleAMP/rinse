# Rinse

A fast profanity detector for random strings.

Rinse makes sure that random identifiers, such as the ones of short URLs, do
not accidentally contain offensive words, also when spelled with look-alike
digits (`sh1t`, `4ss`). It is a maintained fork of
[soap](https://github.com/hundredwatt/soap), extracted from a URL shortener.

## Installation

Install the gem and add to the application's Gemfile by executing:

    $ bundle add rinse

If bundler is not being used to manage dependencies, install the gem by executing:

    $ gem install rinse

## Usage

```ruby
require 'rinse'

Rinse.profane?('x9fUcKq') # => true
Rinse.profane?('plain')   # => false
```

`Rinse.detect_profanity` is an alias of `Rinse.profane?`, so code written for
soap only needs `Soap` renamed to `Rinse`.

The words are in `data/rinse/words.txt`, and the look-alike characters in
`Rinse::LOOK_ALIKES`.

## Performance

Rinse detects exactly the same strings as soap 1.0.2, with a smaller pattern:
words that contain another word are dropped, and the rest share their common
prefixes. Matching ASCII strings allocates no objects. Compared with soap
(`benchmark/profane.rb`, Ruby 4.0):

| | soap 1.0.2 | rinse |
|---|---|---|
| 200,000 strings of 6 characters | 2.44 s | 0.31 s |
| 2,000 strings of 1,000 characters | 1.31 s | 0.21 s |
| Objects allocated per call | 2 | 0 |

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run
`bundle exec rake` to run the specs and RuboCop. You can also run `bin/console`
for an interactive prompt that will allow you to experiment.

To compare with soap, run `gem install soap -v 1.0.2` and
`ruby -Ilib benchmark/profane.rb`.

## Release

Update the version number in `lib/rinse/version.rb` and `CHANGELOG.md`, then
push a `v` tag (e.g. `v1.0.0`). The `gem-push` workflow publishes the gem to
GitHub Packages and to RubyGems.org, through RubyGems.org trusted publishing.

## License

The gem is available as open source under the terms of the
[MIT License](https://opensource.org/licenses/MIT).
