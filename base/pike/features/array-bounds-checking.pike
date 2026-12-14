int read_at(array(int) numbers, int index) {
    return numbers[index];
}

int main() {
    array(int) numbers = ({ 10, 20, 30 });
    int valid = read_at(numbers, 2);
    mixed failure = catch { read_at(numbers, 5); };
    write("valid=%d bounds_error=%d\n", valid, failure != 0);
    return 0;
}
