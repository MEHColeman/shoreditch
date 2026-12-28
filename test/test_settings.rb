# frozen_string_literal: true

require_relative "test_helper"
require "ostruct"
require "bridgetown"

# Loading the theme registers its initializer, which needs a site. These tests
# use only the module and the component.
Bridgetown.singleton_class.define_method(:initializer) { |*, **| nil }

require "shoreditch"
require_relative "../components/shoreditch/comments"

class TestSettings < Minitest::Test
  DEFAULT = Shoreditch::DEFAULTS[:accent]
  GISCUS = { repo: "a/b", repo_id: "r", category: "c", category_id: "d" }.freeze

  def test_an_accent_that_could_break_the_style_rule_is_replaced
    ["red; } body { color: red", "</style>", "url(x)", "#12", ""].each do |value|
      assert_equal DEFAULT, Shoreditch.css_colour(value), value.inspect
    end
  end

  def test_an_accent_in_an_accepted_form_is_kept_whether_or_not_it_is_a_colour
    ["#abc", "#c7254e", "rgb(1, 2, 3)", "hsl(1 2% 3%)", "rebeccapurple", "banana", "#12345"].each do |value|
      assert_equal value, Shoreditch.css_colour(value)
    end
  end

  def comments?(settings, front_matter = {})
    site = OpenStruct.new(config: OpenStruct.new(shoreditch: { comments: settings }))
    Shoreditch::Comments.new(site: site, resource: OpenStruct.new(data: OpenStruct.new(front_matter))).render?
  end

  def test_comments_are_on_only_with_all_four_values
    assert comments?(GISCUS)
    refute comments?(nil)
    GISCUS.each_key { |key| refute comments?(GISCUS.merge(key => " ")), key.to_s }
  end

  def test_an_excerpt_is_styled_as_plain_text_on_at_most_three_lines
    css = File.read(File.expand_path("../content/shoreditch/shoreditch.css", __dir__))
    excerpt = css[/^\.sd-post-excerpt \{[^}]*\}/]
    flattened = css[/^\.sd-content \.sd-post-excerpt :is\(p, blockquote,[^{]*\{[^}]*\}/]

    assert_includes excerpt, "-webkit-line-clamp: 3;"
    ["border: 0;", "background: none;", "font-style: inherit;"].each { |rule| assert_includes flattened, rule }
  end

  def test_a_post_turns_comments_off
    refute comments?(GISCUS, comments: false)
  end
end
