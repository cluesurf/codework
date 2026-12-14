Profile = Struct.new(:city, keyword_init: true)
User = Struct.new(:profile, keyword_init: true)

def city_of(user)
  user&.profile&.city || "unknown"
end

ada = User.new(profile: Profile.new(city: "Berkeley"))
guest = User.new(profile: nil)

puts city_of(ada)
puts city_of(guest)
puts city_of(nil)
