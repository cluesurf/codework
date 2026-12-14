I64 values[4] = {10, 20, 30, 40};
I64 *ptr = &values[0];
I64 third = *(ptr + 2);
I64 diff = (ptr + 3) - ptr;

"third=%d diff=%d\n", third, diff;
