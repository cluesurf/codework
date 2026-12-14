/* Width, left alignment, and zero-padded precision specifiers in printf */
BEGIN
{
    this->label = "pi";
    this->whole = 3;
    this->frac = 14;

    printf("%-6s %d.%02d\n", this->label, this->whole, this->frac);
    exit(0);
}
