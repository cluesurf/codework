uint totalWordLength(const array<string> &in words) {
    uint total = 0;
    foreach (const string &in word : words) {
        total += word.length();
    }
    return total;
}

void main() {
    array<string> words = { "ant", "bear", "cat" };
    print(totalWordLength(words) + "\n");
}
