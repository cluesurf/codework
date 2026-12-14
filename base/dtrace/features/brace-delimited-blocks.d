/* Brace-delimited probe action and conditional blocks */
BEGIN
{
    this->value = 120;
    this->low = 0;
    this->high = 100;

    if (this->value < this->low) {
        this->clamped = this->low;
    } else if (this->value > this->high) {
        this->clamped = this->high;
    } else {
        this->clamped = this->value;
    }

    printf("clamped = %d\n", this->clamped);
    exit(0);
}
