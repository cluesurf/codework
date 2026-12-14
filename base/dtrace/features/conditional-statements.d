/* Conditional if / else if / else statement classifying numeric sign */
BEGIN
{
    int n = -7;
    string sign;

    if (n > 0) {
        sign = "pos";
    } else if (n == 0) {
        sign = "zero";
    } else {
        sign = "neg";
    }

    printf("n=%d -> %s\n", n, sign);
    exit(0);
}
