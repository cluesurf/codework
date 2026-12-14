let user = {
  name: "Ada",
  role: "admin",
  greet: fun() -> Str do
    return("Hello, " + user.name)
  end
}

print(user.greet())
