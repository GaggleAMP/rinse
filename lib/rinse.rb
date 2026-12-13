# frozen_string_literal: true

require_relative 'rinse/version'

# Detects profanity in random strings, such as the identifiers of short URLs,
# including words spelled with look-alike digits (e.g. `sh1t`, `a55`).
module Rinse
  # Look-alike characters that each letter matches, besides itself.
  LOOK_ALIKES = {
    'a' => '4', 'b' => '6', 'e' => '3', 'g' => '9',
    'i' => '1l', 'l' => '1i', 'o' => '0', 't' => '1'
  }.freeze

  # The words to detect, lowercase.
  WORDS = File.readlines(File.expand_path('../data/rinse/words.txt', __dir__), chomp: true)
              .reject(&:empty?).uniq.map(&:freeze).freeze

  class << self
    # Returns whether the string contains any of the WORDS, in any letter case
    # and with look-alike characters.
    def profane?(string)
      string = string.downcase unless string.ascii_only?
      PATTERN.match?(string)
    end

    alias detect_profanity profane?

    private

    # The set of characters that each character of a word matches, sorted so
    # that letters with the same look-alikes (`i` and `l`) give the same set.
    def character_set(char)
      chars = (char + LOOK_ALIKES.fetch(char, '')).chars
      chars.concat(chars.grep(/[a-z]/).map(&:upcase)).sort.join
    end

    # Builds a pattern equivalent to matching any of the words, but faster:
    #
    # * A word that contains another word (as character sets) is dropped, as
    #   the shorter word already matches wherever the longer one would.
    # * The words share their common prefixes in a trie, so each position of
    #   the string is tested against each prefix once, not once per word.
    #
    # Upper case letters are part of the character sets, which avoids both a
    # downcased copy of each (ASCII) string and the Unicode case folding of
    # the ignore case option.
    def build_pattern(words)
      sets = words.to_h { |word| [word, word.chars.map { |char| character_set(char) }] }
      keys = sets.transform_values { |set| "\0#{set.join("\0")}\0" }
      words = words.reject { |word| words.any? { |other| other != word && keys[word].include?(keys[other]) } }

      trie = {}
      words.each { |word| sets[word].reduce(trie) { |node, set| node[set] ||= {} }[:end] = true }
      Regexp.new(alternation(trie))
    end

    def alternation(node)
      alternatives = node.except(:end).map do |set, child|
        (set.size == 1 ? Regexp.escape(set) : "[#{set}]") + (child[:end] ? '' : alternation(child))
      end
      alternatives.one? ? alternatives.first : "(?:#{alternatives.join('|')})"
    end
  end

  PATTERN = build_pattern(WORDS)
end
