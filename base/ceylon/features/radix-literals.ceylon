shared void run() {
    Integer binary = $101010;
    Integer hex = #2A;
    // Ceylon uses $ for binary and # for hex; base-8 parses via Integer.parse.
    assert (is Integer octal = Integer.parse("52", 8));
    print("binary=``binary`` octal=``octal`` hex=``hex``");
    print(binary == octal && octal == hex);
}
