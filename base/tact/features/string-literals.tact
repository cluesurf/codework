fun buildGreeting(): String {
    let greeting: String = "Hello, \"world\"\n";
    require(greeting.asSlice().bits() > 0, "non-empty greeting");
    return greeting;
}
