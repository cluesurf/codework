array(int) tail_pair(array(int) items) {
    return ({ items[-1], items[-2] });
}

int main() {
    array(int) pair = tail_pair(({ 10, 20, 30, 40, 50 }));
    write("(%d, %d)\n", pair[0], pair[1]);
    return 0;
}
