use v5.40;

sub greet($name, $punctuation = "!") {
    return "Hello, $name$punctuation";
}

say greet("Ada");
say greet("Ada", "?");
