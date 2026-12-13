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

Rinse.detect_profanity('x9fUcKq') # => true
Rinse.detect_profanity('plain')   # => false
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run
`bundle exec rake` to run the specs and RuboCop. You can also run `bin/console`
for an interactive prompt that will allow you to experiment.

## Release

Update the version number in `lib/rinse/version.rb` and `CHANGELOG.md`, then
push a `v` tag (e.g. `v1.0.0`). The `gem-push` workflow publishes the gem to
GitHub Packages and to RubyGems.org, through RubyGems.org trusted publishing.

## License

The gem is available as open source under the terms of the
[MIT License](https://opensource.org/licenses/MIT).
