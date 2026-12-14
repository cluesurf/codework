sumDoubled(): int {
    nums := array[] of {1, 2, 3};
    total := 0;
    for (i := 0; i < len nums; i++) {
        doubled := nums[i] * 2;
        total += doubled;
    }
    return total; # 12
}
