# Run under Inferno Dis JIT (emu -c1) to compile hot Dis bytecode to native code
sum_step(n: int): big {
    total := big 0;
    for (i := 1; i <= n; i++) {
        total += big i;
    }
    return total;
}

benchmark(): big {
    return sum_step(100000);
}
