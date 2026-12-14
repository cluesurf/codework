sumMiddle(): int {
    nums := array[] of {10, 20, 30, 40, 50};
    mid := nums[1:4];
    total := 0;
    for (i := 0; i < len mid; i++) {
        total += mid[i];
    }
    return total; # 90
}
