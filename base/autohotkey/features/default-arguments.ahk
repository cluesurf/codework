#Requires AutoHotkey v2.0

Greet(name, punctuation := "!") {
    return "Hello, " name punctuation
}

excited := Greet("Ada")      ; "Hello, Ada!"
question := Greet("Ada", "?") ; "Hello, Ada?"
