void main () {
    string address = """Line 1
Line 2""";

    string[] lines = address.split ("\n");
    print ("%d\n", lines.length);
    print ("%s\n", address);
}
