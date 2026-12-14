% Official matlab-language-server provides LSP hover signatures and go-to-definition
% Hovering on greet reports: greet(name (1,1) string) -> (1,1) string
assert(greet("Ada") == "Hello, Ada!");

function message = greet(name)
    arguments
        name (1,1) string
    end
    arguments (Output)
        message (1,1) string
    end
    message = "Hello, " + name + "!";
end
