# frozen_string_literal: true

require_relative 'rinse/version'

# Detects profanity in random strings, such as the identifiers of short URLs,
# including words spelled with look-alike digits (e.g. `sh1t`, `a55`).
module Rinse
  WORDS = File.readlines(File.expand_path('rinse/words.txt', __dir__), chomp: true).freeze
  LETTERS = {
    'a' => 'a4', 'b' => 'b6', 'c' => 'c', 'd' => 'd', 'e' => 'e3', 'f' => 'f', 'g' => 'g9',
    'h' => 'h', 'i' => 'i1l', 'j' => 'j', 'k' => 'k', 'l' => 'i1l', 'm' => 'm', 'n' => 'n',
    'o' => 'o0', 'p' => 'p', 'q' => 'q', 'r' => 'r', 's' => 's', 't' => 't1', 'u' => 'u',
    'v' => 'v', 'w' => 'w', 'x' => 'x', 'y' => 'y', 'z' => 'z'
  }.freeze
  CHAR_CLASSES = LETTERS.transform_values { |set| "[#{set}]" }.freeze
  PATTERN = /#{WORDS.map { |word| word.chars.map { |letter| CHAR_CLASSES[letter] }.join }.join('|')}/

  def self.detect_profanity(test_string)
    !test_string.downcase.match(PATTERN).nil?
  end
end
