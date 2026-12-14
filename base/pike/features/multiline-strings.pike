int main() {
    string address = #"Line 1
Line 2";
    array(string) lines = address / "\n";
    write("%d: %s | %s\n", sizeof(lines), lines[0], lines[1]);
    return 0;
}
