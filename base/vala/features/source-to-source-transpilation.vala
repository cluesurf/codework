// Emit readable C source without linking:
// valac -C source-to-source-transpilation.vala
// Compile and run directly with valac:
string greet (string name) {
    return @"Hello, $name!";
}

void main () {
    print ("%s\n", greet ("Ada"));
}
