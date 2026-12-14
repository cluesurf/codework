mixed load_raw(int(0..1) flag) {
    return flag ? 21 : "bad";
}

int double_count(int count) {
    if (!intp(count)) {
        error("Contract error: expected int, got %O\n", count);
    }
    return count * 2;
}

int main() {
    write("valid=%d\n", double_count(load_raw(1)));
    mixed failure = catch {
        double_count(load_raw(0));
    };
    write("contract_failed=%d\n", failure != 0);
    return 0;
}
