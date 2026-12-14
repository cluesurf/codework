# Inline module expressions instantiate live objects with fields and methods directly.
user := module()
    export name := "Ada", role := "admin", Greet;
    Greet := proc()
        return cat("Hello, ", name);
    end proc;
end module:

print(user:-Greet()); # "Hello, Ada"
print(user:-role);    # "admin"
