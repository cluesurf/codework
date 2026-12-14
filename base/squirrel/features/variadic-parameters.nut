function sumAll(...) {
    local total = 0;
    for (local i = 0; i < vargv.len(); i++) {
        total += vargv[i];
    }
    return total;
}

print(sumAll(1, 2, 3, 4) + "\n");
