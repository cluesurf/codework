# Build the package archive with: gem build hello-demo.gemspec
spec = Gem::Specification.new do |gem|
  gem.name = "hello-demo"
  gem.version = "0.1.0"
  gem.summary = "Minimal RubyGems package manifest"
  gem.authors = ["Ada"]
  gem.files = ["lib/hello_demo.rb"]
end

puts "#{spec.name} #{spec.version}"
