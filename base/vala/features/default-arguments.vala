string greet (string name, string punctuation = "!") {
    return @"Hello, $(name)$(punctuation)";
}

void main () {
    print ("%s\n", greet ("Ada"));
    print ("%s\n", greet ("Ada", "?"));
}
