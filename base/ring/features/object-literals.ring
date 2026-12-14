user = [
    :name = "Ada",
    :role = "admin",
    :greet = func { return "Hello, Ada" }
]

see user[:name] + nl
see call user[:greet]() + nl
