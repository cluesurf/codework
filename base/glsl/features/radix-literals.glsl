#version 460 core

bool verifyRadixLiterals() {
    int decimalVal = 42;
    int octalVal = 052;   // C-style octal literal
    int hexVal = 0x2A;    // hexadecimal literal
    return (decimalVal == octalVal) && (octalVal == hexVal);
}
