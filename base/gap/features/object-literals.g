user := rec(
    name := "Ada",
    role := "admin",
    greet := function(self)
        return Concatenation("Hello, ", self.name);
    end
);

Print(user.greet(user), "\n");
