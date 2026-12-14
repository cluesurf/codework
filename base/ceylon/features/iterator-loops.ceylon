Integer totalChars({String*} words) {
    variable Integer total = 0;
    for (word in words) {
        total += word.size;
    }
    return total;
}

shared void run() {
    print(totalChars(["ant", "bear", "cat"]));
    print(totalChars([]));
}
