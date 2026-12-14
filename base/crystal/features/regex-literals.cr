SEMVER = /\A\d+\.\d+\.\d+\z/

def matches_semver?(text : String) : Bool
  SEMVER.matches?(text)
end

puts matches_semver?("1.4.2")
puts matches_semver?("v1.4")
