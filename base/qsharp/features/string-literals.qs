namespace Example {
    @EntryPoint()
    function Main() : Bool {
        let greeting = "Hello, \"world\"\n";
        Message(greeting);
        return greeting == "Hello, \"world\"\n";
    }
}
