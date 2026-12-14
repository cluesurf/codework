fun int countDigits(int n) {
    0 => int digits;
    do {
        n / 10 => n;
        digits++;
    } while (n > 0);
    return digits;
}

<<< countDigits(0), countDigits(420) >>>; // 1 3
