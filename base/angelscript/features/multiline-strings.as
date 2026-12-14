void main() {
    string address = """Line 1
Line 2""";
    bool hasBreak = address.findFirst("\n") >= 0;
    print(address + "\nbreak=" + hasBreak + "\n");
}
