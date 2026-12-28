# frozen_string_literal: true

require "minitest/autorun"
require "tmpdir"
require "fileutils"

# Runs bridgetown.automation.rb against a folder, with its Thor actions stubbed.
# scripts/exercise-automation.sh runs it on a real site, which needs the network.
class TestAutomation < Minitest::Test
  SCRIPT = File.expand_path("../bridgetown.automation.rb", __dir__)

  class Site
    attr_reader :initializer

    def initialize(accent, legend)
      @answers = [accent, legend]
    end

    def add_gem(*) = nil
    def say(*) = nil
    def ask(*) = @answers.shift
    def add_initializer(_name) = @initializer = yield

    def create_file(path, content = nil, **)
      FileUtils.mkdir_p(File.dirname(path))
      File.write(path, content || yield)
    end

    def remove_file(path) = FileUtils.rm(path)
  end

  def apply(accent: "", legend: "", files: {})
    Dir.mktmpdir do |dir|
      Dir.chdir(dir) do
        files.each do |path, text|
          FileUtils.mkdir_p(File.dirname(path))
          File.write(path, text)
        end
        site = Site.new(accent, legend)
        site.instance_eval(File.read(SCRIPT), SCRIPT)
        yield site
      end
    end
  end

  DEFAULTS = "src/_posts/_defaults.yml"

  def test_creates_the_post_defaults_when_there_are_none
    apply { assert_equal "layout: shoreditch/post\n", File.read(DEFAULTS) }
  end

  def test_keeps_post_defaults_the_owner_wrote
    apply(files: { DEFAULTS => "layout: mine\n" }) { assert_equal "layout: mine\n", File.read(DEFAULTS) }
  end

  def test_keeps_a_layout_and_a_stylesheet_the_owner_edited
    files = { "src/_layouts/default.erb" => "mine", "frontend/styles/index.css" => "body {}" }

    apply(files: files) { files.each { |path, text| assert_equal text, File.read(path) } }
  end

  def test_writes_accepted_answers_into_the_initializer
    apply(accent: "#aa3355", legend: "TEST") do |site|
      assert_includes site.initializer, %(accent "#aa3355")
      assert_includes site.initializer, %(logo_legend "TEST")
    end
  end

  def test_drops_an_unsafe_answer
    ['a"b', "a\\b", "a\nb", "a\rb", 'a#{b}', 'a#@b', 'a#$b'].each do |answer|
      apply(accent: answer, legend: answer) { |site| assert_equal "", site.initializer, answer.inspect }
    end
  end
end
