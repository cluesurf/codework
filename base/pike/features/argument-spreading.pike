int sum_three(int first, int second, int third) {
    return first + second + third;
}

int main() {
    array(int) numbers = ({ 4, 5, 6 });
    array(int) other = ({ 10, -3, 2 });
    write("%d %d\n", sum_three(@numbers), sum_three(@other));
    return 0;
}
