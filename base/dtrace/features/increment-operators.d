/* Postfix and prefix increment operators */
BEGIN
{
    int counter = 5;
    int before = counter++;
    int after = ++counter;

    printf("before=%d after=%d counter=%d\n", before, after, counter);
    exit(0);
}
