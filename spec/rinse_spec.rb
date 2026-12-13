# frozen_string_literal: true

require 'securerandom'

RSpec.describe Rinse do
  # The matcher of soap 1.0.2, which Rinse forks, to check that Rinse detects
  # exactly the same strings.
  let(:soap_pattern) do
    classes = {
      'a' => 'a4', 'b' => 'b6', 'e' => 'e3', 'g' => 'g9', 'i' => 'i1l',
      'l' => 'i1l', 'o' => 'o0', 't' => 't1'
    }
    Regexp.new(described_class::WORDS.map { |word| word.chars.map { |c| "[#{classes.fetch(c, c)}]" }.join }.join('|'))
  end

  def soap_detect(string)
    string.downcase.match?(soap_pattern)
  end

  it 'has a version number' do
    expect(Rinse::VERSION).not_to be_nil
  end

  describe '.profane?' do
    it 'detects words in any letter case' do
      expect(described_class.profane?('SHiT')).to be(true)
    end

    it 'detects words inside a string' do
      expect(described_class.profane?('x9fUcKq')).to be(true)
    end

    it 'detects words spelled with look-alike digits' do
      expect(described_class.profane?('sh1t')).to be(true)
      expect(described_class.profane?('4ss')).to be(true)
      expect(described_class.profane?('p00p')).to be(true)
      expect(described_class.profane?('6i7ch')).to be(false)
      expect(described_class.profane?('6l7ch')).to be(false)
      expect(described_class.profane?('6itch')).to be(true)
    end

    it 'detects words that contain other words' do
      expect(described_class.profane?('fatass')).to be(true)
      expect(described_class.profane?('fuckers')).to be(true)
    end

    it 'does not detect clean strings' do
      expect(described_class.profane?('plain')).to be(false)
      expect(described_class.profane?('')).to be(false)
    end

    it 'detects non-ASCII strings after downcasing them' do
      expect(described_class.profane?('ÄSS')).to be(false)
      expect(described_class.profane?('CRAPé')).to be(true)
    end

    it 'detects the same random strings as soap' do
      strings = Array.new(20_000) { SecureRandom.base64(9).tr('/+', 'xy') }
      expect(strings.select { |string| described_class.profane?(string) })
        .to eq(strings.select { |string| soap_detect(string) })
    end

    it 'detects every word as soap does, also with look-alikes and in upper case' do
      variants = described_class::WORDS.flat_map do |word|
        [word, word.upcase, word.tr('aeiot', '43010'), "x#{word[1..]}", word[0..-2]]
      end
      expect(variants.map { |string| described_class.profane?(string) })
        .to eq(variants.map { |string| soap_detect(string) })
    end

    it 'does not allocate objects for ASCII strings' do
      string = 'aB3dE6gH'
      described_class.profane?(string)
      allocated = GC.stat(:total_allocated_objects)
      100.times { described_class.profane?(string) }
      expect(GC.stat(:total_allocated_objects) - allocated).to be < 10
    end
  end

  describe '.detect_profanity' do
    it 'is an alias of .profane?, as in soap' do
      expect(described_class.detect_profanity('SHiT')).to be(true)
      expect(described_class.detect_profanity('plain')).to be(false)
    end
  end

  describe 'PATTERN' do
    it 'is smaller than one alternative per word, despite the upper case letters' do
      expect(described_class::PATTERN.source.size).to be < soap_pattern.source.size
    end
  end
end
