# frozen_string_literal: true

# Compares Rinse with soap 1.0.2, which it forks:
#
#   gem install soap -v 1.0.2
#   ruby -Ilib benchmark/profane.rb

require 'benchmark'
require 'securerandom'
gem 'soap', '1.0.2'
require 'soap'
require 'rinse'

short = Array.new(200_000) { SecureRandom.alphanumeric(6) }
long = Array.new(2_000) { SecureRandom.alphanumeric(1_000) }

puts "Pattern size: soap #{Soap::PATTERN.source.size}, rinse #{Rinse::PATTERN.source.size} characters"
Benchmark.bm(18) do |x|
  x.report('soap 6 chars') { short.each { |s| Soap.detect_profanity(s) } }
  x.report('rinse 6 chars') { short.each { |s| Rinse.profane?(s) } }
  x.report('soap 1000 chars') { long.each { |s| Soap.detect_profanity(s) } }
  x.report('rinse 1000 chars') { long.each { |s| Rinse.profane?(s) } }
end

[['soap', ->(s) { Soap.detect_profanity(s) }], ['rinse', ->(s) { Rinse.profane?(s) }]].each do |name, detect|
  allocated = GC.stat(:total_allocated_objects)
  short.each(&detect)
  puts "#{name}: #{(GC.stat(:total_allocated_objects) - allocated).fdiv(short.size).round(2)} objects per call"
end
