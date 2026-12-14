module DefaultArgs

str greet(str name, str punctuation = "!") {
    return "Hello, <name><punctuation>";
}

tuple[str, str] demoGreet() {
    return <greet("Ada"), greet("Ada", punctuation = "?")>;
}
