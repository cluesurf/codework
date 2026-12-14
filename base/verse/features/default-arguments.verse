Greet(Name : string, ?Punctuation : string = "!") : string =
    "Hello, {Name}{Punctuation}"

RunGreet() : tuple(string, string) =
    (Greet("Ada"), Greet("Ada", ?Punctuation := "?"))
