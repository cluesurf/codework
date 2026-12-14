// Return twice the given integer value.
int double_value(int number) {
    return number * 2; // Multiply by 2 before returning.
}

int main() {
    write("%d %d\n", double_value(6), double_value(-3));
    return 0;
}
