/* Run with C preprocessor enabled: dtrace -C -s text-macros.d */
#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

BEGIN
{
    printf("max1=%d max2=%d\n",
        MAX_VALUE(10, 25),
        MAX_VALUE(3 + 4, 6));
    exit(0);
}
