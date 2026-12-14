function halvings(n) {
    var count = 0;
    while (n > 1) {
        n = n div 2;
        count += 1;
    }
    return count;
}
