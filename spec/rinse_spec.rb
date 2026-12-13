# frozen_string_literal: true

RSpec.describe Rinse do
  it 'has a version number' do
    expect(Rinse::VERSION).not_to be_nil
  end

  describe '.detect_profanity' do
    it 'detects words in any letter case' do
      expect(described_class.detect_profanity('SHiT')).to be(true)
    end

    it 'does not detect clean strings' do
      expect(described_class.detect_profanity('plain')).to be(false)
    end
  end
end
