local user = {
  name = "Ada",
  role = "admin",
  greet = function(self)
    return "Hello, " .. self.name
  end,
}

print(user:greet())
print(user.role)
