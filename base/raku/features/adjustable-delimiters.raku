sub raw-quoted(--> Str) {
    Q[[she said "it's #ok#"]]
}

my Str $quoted = raw-quoted();
say $quoted;
say $quoted.chars;
