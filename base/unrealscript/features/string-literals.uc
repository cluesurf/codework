class StringLiteralDemo extends Object;

function bool CheckGreeting() {
    local string Greeting;
    Greeting = "Hello, \"world\"\n";
    return Right(Greeting, 1) == Chr(10);
}
