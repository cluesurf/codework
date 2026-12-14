int main() {
    int letter = 'A';
    int omega = 'Ω';
    int(0..1) matched = (letter == 65) && (omega == 937);
    write("A=%d omega=%d matched=%d\n", letter, omega, matched);
    return 0;
}
