int total_chars(array(string) words) {
    int total = 0;
    foreach (words, string word) {
        total += sizeof(word);
    }
    return total;
}

int main() {
    write("%d %d\n", total_chars(({ "ant", "bear", "cat" })), total_chars(({})));
    return 0;
}
