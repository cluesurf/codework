# frozen_string_literal: true

require "liquid"

code_path = ARGV[0]
source = File.read(code_path, encoding: "UTF-8")
template = Liquid::Template.parse(source, error_mode: :strict)

rendered_html = template.render!(
  {
    "title" => "Prime Sieve Summary",
    "constraint" => "Bounds: 2 <= n < 1000000 & limit > 1",
    "rows" => [
      { "language" => "Rust", "median_microseconds" => "3,369", "peak_memory_kilobytes" => "2,976", "status" => "pass" },
      { "language" => "Go", "median_microseconds" => "7,840", "peak_memory_kilobytes" => "6,144", "status" => "pass" },
      { "language" => "Python", "median_microseconds" => "84,210", "peak_memory_kilobytes" => "14,336", "status" => "pass" }
    ],
    "code_snippet" => "for prime in 2..limit { if prime * prime <= limit && limit > 1 { mark(prime) } }",
    "formula" => "T(n) = O(n log log n)"
  },
  strict_variables: true
)

raise "missing heading" unless rendered_html.include?("<h1>Prime Sieve Summary</h1>")
raise "missing escaped constraint" unless rendered_html.include?("2 &lt;= n &lt; 1000000 &amp; limit &gt; 1")
raise "missing escaped code" unless rendered_html.include?("prime * prime &lt;= limit &amp;&amp; limit &gt; 1")
raise "missing aligned numeric values" unless rendered_html.include?("3,369") && rendered_html.include?("84,210")
raise "missing math block" unless rendered_html.include?('<math display="block">')

puts "pass"
