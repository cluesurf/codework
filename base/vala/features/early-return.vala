int first_even (int[] numbers) {
    foreach (int number in numbers) {
        if (number % 2 == 0) {
            return number;
        }
    }
    return -1;
}

void main () {
    print ("%d\n", first_even (new int[] { 1, 3, 8, 10 }));
    print ("%d\n", first_even (new int[] { 1, 3, 5 }));
}
