fn count_digits(n) {
    let digits = 0;
    do {
        n /= 10;
        digits += 1;
    } while n > 0;
    digits
}

print(count_digits(0));    // 1
print(count_digits(2048)); // 4
