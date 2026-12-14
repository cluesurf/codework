struct Profile
  getter city : String?

  def initialize(@city : String? = nil)
  end
end

struct User
  getter profile : Profile?

  def initialize(@profile : Profile? = nil)
  end
end

def city_of(user : User?) : String
  user.try(&.profile).try(&.city) || "unknown"
end

puts city_of(User.new(Profile.new("Berkeley")))
puts city_of(User.new)
