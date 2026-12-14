uint code_point (unichar value) {
    return (uint) value;
}

void main () {
    unichar letter = 'A';
    unichar omega = 'Ω';

    print ("%u %u\n", code_point (letter), code_point (omega));
}
