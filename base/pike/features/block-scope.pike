array(int) block_scope_demo() {
    int total = 10;
    int inner_total = 0;
    {
        int total = 25;
        inner_total = total;
    }
    return ({ inner_total, total });
}

int main() {
    array(int) result = block_scope_demo();
    write("(%d, %d)\n", result[0], result[1]);
    return 0;
}
