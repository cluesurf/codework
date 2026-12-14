/* Mutable global variable assignment across statements */
BEGIN
{
    score = 10;
    score = score + 15;
    score = 40;
    printf("score = %d\n", score);
    exit(0);
}
