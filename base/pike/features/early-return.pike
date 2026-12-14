int first_even(array(int) numbers) {
    foreach (numbers, int number) {
        if (number % 2 == 0) {
            return number;
        }
    }
    return -1;
}

int main() {
    write("%d %d\n", first_even(({ 1, 3, 8, 10 })), first_even(({ 1, 3, 5 })));
    return 0;
}
