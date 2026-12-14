/* Inline ternary conditional expression initializes tier directly */
BEGIN
{
    this->temp = 22;
    this->tier = (this->temp >= 30) ? "hot"
               : (this->temp >= 15) ? "mild"
               : "cold";

    printf("tier = %s\n", this->tier);
    exit(0);
}
