void main () {
    string greeting = "Hello, \"world\"\n";
    assert (greeting.length == 15);
    assert (greeting.has_suffix ("\n"));
    print ("%d\n", greeting.length);
    print ("%s", greeting);
}
