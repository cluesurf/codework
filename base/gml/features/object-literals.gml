var user = {
    name: "Ada",
    role: "admin",
    greet: function() {
        return "Hello, " + name;
    }
};

var greeting = user.greet();
