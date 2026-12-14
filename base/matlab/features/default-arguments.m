% Default parameter values are declared directly in the arguments block
assert(greet("Ada") == "Hello, Ada!");
assert(greet("Ada", "?") == "Hello, Ada?");

function message = greet(name, punctuation)
    arguments
        name (1,1) string
        punctuation (1,1) string = "!"
    end
    message = "Hello, " + name + punctuation;
end
