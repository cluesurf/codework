/* Static integer declarations checked before kernel bytecode loading */
int64_t unit_price;
int64_t quantity;
int64_t line_total;

BEGIN
{
    unit_price = 15;
    quantity = 3;
    line_total = unit_price * quantity;
    printf("line_total = %lld\n", line_total);
    exit(0);
}
