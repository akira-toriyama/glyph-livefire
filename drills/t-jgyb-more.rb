# t-jgyb: ruby for GitHub to count as a language of this repository.
module Drills
  LANGUAGES = %w[actions go ruby].freeze

  def self.added(before, after)
    (after - before).select { |language| LANGUAGES.include?(language) }
  end
end
