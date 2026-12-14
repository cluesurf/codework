sub greet(Str $name, Str $punctuation = '!' --> Str) {
    "Hello, $name$punctuation"
}

say greet('Ada');
say greet('Ada', '?');
