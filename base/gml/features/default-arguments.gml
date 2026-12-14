function greet(name, punctuation = "!") {
    return "Hello, " + name + punctuation;
}

var default_msg = greet("Ada");
var custom_msg = greet("Ada", "?");
