ALLOWED_ROLES = ["admin", "editor", "viewer"]

def allowed_role?(role : String) : Bool
  role.in?(ALLOWED_ROLES)
end

puts allowed_role?("editor")
puts allowed_role?("guest")
