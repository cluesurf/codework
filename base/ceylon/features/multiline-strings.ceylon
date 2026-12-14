shared void run() {
    String address =
        "Line 1
         Line 2";
    [String+] lines = address.lines.sequence();
    print(address);
    print(lines.size);
}
