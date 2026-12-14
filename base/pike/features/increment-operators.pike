int main() {
    int counter = 5;
    int before = counter++;
    int after = ++counter;
    write("before=%d after=%d counter=%d\n", before, after, counter);
    return 0;
}
