fn greet {|name &punctuation=!|
    put "Hello, "$name$punctuation
}

put (greet Ada) (greet Ada &punctuation=?)
