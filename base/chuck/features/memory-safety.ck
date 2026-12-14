fun int sumSlice(int values[]) {
    0 => int total;
    for (0 => int i; i < values.size(); i++) {
        values[i] +=> total;
    }
    return total;
}

[10, 20, 30] @=> int numbers[];
sumSlice(numbers) => int s;
numbers << 40;
<<< s, numbers.size() >>>; // 60 4
