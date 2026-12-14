sumAndMutate(): (int, int) {
    nums := array[] of {10, 20, 30};
    view := nums[0:len nums];
    total := 0;
    for (i := 0; i < len view; i++) {
        total += view[i];
    }
    nums[0] = 99; # bounds-checked, memory-safe array access
    return (total, nums[0]);
}
