/* Scaled pointer arithmetic over a contiguous int array in scratch memory */
BEGIN
{
    int *ptr = (int *)alloca(4 * sizeof(int));
    ptr[0] = 10;
    ptr[1] = 20;
    ptr[2] = 30;
    ptr[3] = 40;

    printf("*(ptr + 2) = %d, diff = %d\n", *(ptr + 2), (ptr + 3) - ptr);
    exit(0);
}
