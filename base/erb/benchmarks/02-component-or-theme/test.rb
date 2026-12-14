# frozen_string_literal: true

require "erb"

class RunPanelContext
  include ERB::Util

  attr_reader :runs, :theme

  def initialize(runs:, theme:)
    @runs = runs
    @theme = theme
  end

  def format_integer(value)
    value.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse
  end

  def template_binding
    binding
  end
end

code_path = ARGV[0]
source = File.read(code_path, encoding: "UTF-8")
template = ERB.new(source, trim_mode: "-")

empty_html = template.result(RunPanelContext.new(runs: [], theme: "dark").template_binding)
raise "missing dark theme" unless empty_html.include?('data-theme="dark"')
raise "missing empty state" unless empty_html.include?('data-state="empty"')
raise "missing empty text" unless empty_html.include?("No benchmark runs recorded")
raise "missing empty badge" unless empty_html.include?('data-status="empty"')

populated_html = template.result(
  RunPanelContext.new(
    runs: [
      { language: "Rust", median_microseconds: 3369, status: "pass" },
      { language: "Python", median_microseconds: 84210, status: "fail" }
    ],
    theme: "light"
  ).template_binding
)
raise "missing populated state" unless populated_html.include?('data-state="populated"')
raise "missing pass badge" unless populated_html.include?('data-status="pass"')
raise "missing fail badge" unless populated_html.include?('data-status="fail"')
raise "missing formatted timing" unless populated_html.include?("3,369 us")

puts "pass"
