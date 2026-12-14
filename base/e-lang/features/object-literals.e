def user {
    to name() :String { return "Ada" }
    to role() :String { return "admin" }
    to greet() :String { return `Hello, ${user.name()}` }
}

println(user.greet())
