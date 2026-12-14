/* Raw pointer write into probe-local scratch memory allocated via alloca */
BEGIN
{
    int *ptr = (int *)alloca(sizeof(int));
    *ptr = 10;
    *ptr = 25;

    printf("count = %d\n", *ptr);
    exit(0);
}
