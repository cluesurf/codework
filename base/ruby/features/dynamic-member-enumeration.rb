class User
  def initialize(id, name, active)
    @id = id
    @name = name
    @active = active
  end
end

def sorted_keys(object)
  object.instance_variables.map { |name| name.to_s.delete_prefix("@") }.sort
end

user = User.new(7, "Ada", true)
p sorted_keys(user)
