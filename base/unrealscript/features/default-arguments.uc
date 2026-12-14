class Greeter extends Object;

function string Greet(string Name, optional string Punctuation = "!") {
    return "Hello, " $ Name $ Punctuation;
}

function Run() {
    local string DefaultGreeting, CustomGreeting;
    DefaultGreeting = Greet("Ada");
    CustomGreeting = Greet("Ada", "?");
}
