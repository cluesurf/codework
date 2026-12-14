int safe_div (int a, int b)
    requires (b != 0)
{
    return a / b;
}

void main () {
    int divisor = 2;
    if (divisor != 0) {
        print ("%d\n", safe_div (10, divisor));
    }
    // safe_div (10, 0); // triggers GLib critical precondition failure
}
