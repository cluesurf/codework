int abs_val (int x)
    ensures (result >= 0 && (result == x || result == -x))
{
    return x < 0 ? -x : x;
}

void main () {
    print ("%d %d\n", abs_val (-7), abs_val (4));
}
