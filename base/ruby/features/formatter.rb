# Format Ruby source using the standard syntax_tree gem (or rubocop -A).
require "syntax_tree"

unformatted = <<~RUBY
  def   greet( name )
  "Hello, \#{name}!"
  end
RUBY

puts SyntaxTree.format(unformatted)
