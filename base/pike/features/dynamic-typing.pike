array(int) dynamic_sequence() {
    mixed slot = 10;
    int added = slot + 5;
    slot = "ten";
    int text_length = sizeof(slot);
    return ({ added, text_length });
}

int main() {
    write("%O\n", dynamic_sequence());
    return 0;
}
