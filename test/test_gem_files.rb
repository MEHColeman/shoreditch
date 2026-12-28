# frozen_string_literal: true

require "minitest/autorun"

# What the built gem holds. An allow list, so a new development file fails here.
class TestGemFiles < Minitest::Test
  ROOT = File.expand_path("..", __dir__)
  DIRECTORIES = %w[components content layouts lib].freeze
  FILES = %w[CHANGELOG.md LICENSE.md README.md bridgetown.automation.rb shoreditch.gemspec].freeze

  def test_the_gem_holds_no_development_file
    files = Dir.chdir(ROOT) { Gem::Specification.load("shoreditch.gemspec").files }
    extra = files.reject { |f| FILES.include?(f) || DIRECTORIES.include?(f.split("/").first) }

    refute_empty files
    assert_empty extra
  end
end
