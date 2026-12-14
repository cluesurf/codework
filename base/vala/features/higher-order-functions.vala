delegate int UnaryInt (int value);

int apply_twice (UnaryInt transform, int value) {
    return transform (transform (value));
}

void main () {
    print ("%d\n", apply_twice ((x) => x + 3, 4));
    print ("%d\n", apply_twice ((x) => x * 2, 3));
}
