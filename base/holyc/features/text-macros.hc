#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

I64 first  = MAX_VALUE(10, 25);
I64 second = MAX_VALUE(3 + 4, 6);
"%d %d\n", first, second;
