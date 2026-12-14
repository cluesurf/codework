/* Octal (052), hexadecimal (0x2A), and decimal (42) integer literals */
BEGIN
{
    this->dec = 42;
    this->oct = 052;
    this->hex = 0x2A;

    printf("all_equal = %d\n", (this->dec == this->oct) && (this->oct == this->hex));
    exit(0);
}
