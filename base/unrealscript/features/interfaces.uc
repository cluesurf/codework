interface Greeter;

function string Greet(string Name);

class FriendlyGreeter extends Object implements(Greeter);

function string Greet(string Name) {
    return "Hello, " $ Name $ "!";
}

function string InvokeGreeter(Greeter Target) {
    return Target.Greet("Ada");
}
