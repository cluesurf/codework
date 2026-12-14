# Gemfile:
#   source "https://rubygems.org"
#   gem "helper-lib", "~> 1.0"
#
# Generate lockfile with checksums and install in frozen mode:
#   bundle lock --add-checksums
#   bundle config set --local frozen true
#   bundle install

requirement = Gem::Requirement.new("~> 1.0")
locked_version = Gem::Version.new("1.4.2")

puts requirement.satisfied_by?(locked_version)
