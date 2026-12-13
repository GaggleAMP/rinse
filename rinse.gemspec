# frozen_string_literal: true

require_relative 'lib/rinse/version'

Gem::Specification.new do |spec|
  spec.name = 'rinse'
  spec.version = Rinse::VERSION
  spec.authors = ['GaggleAMP', 'Jason Nochlin']
  spec.email = ['info@gaggleamp.com']

  spec.summary = 'A fast profanity detector for random strings.'
  spec.description = 'Detects profanity, including words spelled with look-alike digits, in ' \
                     'random strings such as the identifiers of short URLs. A maintained fork of soap.'
  spec.homepage = 'https://github.com/GaggleAMP/rinse'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.1.0'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://github.com/GaggleAMP/rinse'
  spec.metadata['changelog_uri'] = 'https://github.com/GaggleAMP/rinse/blob/master/CHANGELOG.md'
  spec.metadata['github_repo'] = 'git@github.com:GaggleAMP/rinse.git'
  spec.metadata['rubygems_mfa_required'] = 'true'

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (File.expand_path(f) == __FILE__) ||
        f.start_with?(*%w[bin/ test/ spec/ benchmark/ features/ .git .github .rspec .rubocop Gemfile Rakefile])
    end
  end
  spec.require_paths = ['lib']
end
