String greet(String name, String punctuation = "!")
        => "Hello, ``name````punctuation``";

shared void run() {
    print(greet("Ada"));
    print(greet("Ada", "?"));
}
