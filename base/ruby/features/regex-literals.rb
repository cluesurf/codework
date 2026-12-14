semver = /\A\d+\.\d+\.\d+\z/

def matches_version?(text, pattern)
  pattern.match?(text)
end

puts matches_version?("1.4.2", semver)
puts matches_version?("v1.4", semver)
