local user = {
    name = "Ada",
    role = "admin",
    function greet() {
        return "Hello, " + name;
    }
};

print(user.greet() + "\n");
