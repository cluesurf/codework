# frozen_string_literal: true

require "liquid"

code_path = ARGV[0]
source = File.read(code_path, encoding: "UTF-8")
template = Liquid::Template.parse(source, error_mode: :strict)

empty_html = template.render!({ "runs" => [], "theme" => "dark" }, strict_variables: true)
raise "missing dark theme" unless empty_html.include?('data-theme="dark"')
raise "missing empty state" unless empty_html.include?('data-state="empty"')
raise "missing empty message" unless empty_html.include?("No benchmark runs recorded")
raise "missing empty badge" unless empty_html.include?('data-status="empty"')

populated_html = template.render!(
  {
    "runs" => [
      { "language" => "Rust", "median_microseconds" => "3,369", "status" => "pass" },
      { "language" => "Python", "median_microseconds" => "84,210", "status" => "fail" }
    ],
    "theme" => "light"
  },
  strict_variables: true
)
raise "missing populated state" unless populated_html.include?('data-state="populated"')
raise "missing pass badge" unless populated_html.include?('data-status="pass"')
raise "missing fail badge" unless populated_html.include?('data-status="fail"')
raise "missing timing" unless populated_html.include?("3,369 us")

puts "pass"
