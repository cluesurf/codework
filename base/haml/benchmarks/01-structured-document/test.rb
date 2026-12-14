# frozen_string_literal: true

require "haml"

class StructuredDocumentScope
  attr_reader :title, :constraint, :rows, :code_snippet, :formula

  def initialize(title:, constraint:, rows:, code_snippet:, formula:)
    @title = title
    @constraint = constraint
    @rows = rows
    @code_snippet = code_snippet
    @formula = formula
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

scope = StructuredDocumentScope.new(
  title: "Prime Sieve Summary",
  constraint: "Bounds: 2 <= n < 1000000 & limit > 1",
  rows: [
    { language: "Rust", median_microseconds: 3369, peak_memory_kilobytes: 2976, status: "pass" },
    { language: "Go", median_microseconds: 7840, peak_memory_kilobytes: 6144, status: "pass" },
    { language: "Python", median_microseconds: 84210, peak_memory_kilobytes: 14336, status: "pass" }
  ],
  code_snippet: "for prime in 2..limit { if prime * prime <= limit && limit > 1 { mark(prime) } }",
  formula: "T(n) = O(n log log n)"
)

rendered_html = render_haml(source, scope)

raise "missing heading" unless rendered_html.include?("<h1>Prime Sieve Summary</h1>")
raise "missing escaped constraint" unless rendered_html.include?("2 &lt;= n &lt; 1000000 &amp; limit &gt; 1")
raise "missing escaped code" unless rendered_html.include?("prime * prime &lt;= limit &amp;&amp; limit &gt; 1")
raise "missing numeric values" unless rendered_html.include?("3,369") && rendered_html.include?("84,210")
raise "missing math block" unless rendered_html.include?("<math display='block'>") || rendered_html.include?('<math display="block">')

puts "pass"
