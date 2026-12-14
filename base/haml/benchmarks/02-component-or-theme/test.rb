# frozen_string_literal: true

require "haml"

class RunPanelScope
  attr_reader :runs, :theme

  def initialize(runs:, theme:)
    @runs = runs
    @theme = theme
  end

  def format_integer(value)
    value.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse
  end
end

def render_haml(source, scope)
  if defined?(Haml::Template)
    Haml::Template.new(escape_html: true) { source }.render(scope)
  else
    Haml::Engine.new(source, escape_html: true).render(scope)
  end
end

code_path = ARGV[0]
source = File.read(code_path, encoding: "UTF-8")

empty_html = render_haml(source, RunPanelScope.new(runs: [], theme: "dark"))
raise "missing dark theme" unless empty_html.include?("data-theme='dark'") || empty_html.include?('data-theme="dark"')
raise "missing empty state" unless empty_html.include?("data-state='empty'") || empty_html.include?('data-state="empty"')
raise "missing empty message" unless empty_html.include?("No benchmark runs recorded")
raise "missing empty badge" unless empty_html.include?("data-status='empty'") || empty_html.include?('data-status="empty"')

populated_html = render_haml(
  source,
  RunPanelScope.new(
    runs: [
      { language: "Rust", median_microseconds: 3369, status: "pass" },
      { language: "Python", median_microseconds: 84210, status: "fail" }
    ],
    theme: "light"
  )
)
raise "missing populated state" unless populated_html.include?("data-state='populated'") || populated_html.include?('data-state="populated"')
raise "missing pass badge" unless populated_html.include?("data-status='pass'") || populated_html.include?('data-status="pass"')
raise "missing fail badge" unless populated_html.include?("data-status='fail'") || populated_html.include?('data-status="fail"')
raise "missing formatted timing" unless populated_html.include?("3,369 us")

puts "pass"
