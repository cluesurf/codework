blockScopeDemo(): (int, int) {
    total := 10;
    innerTotal := 0;
    {
        total := 25;
        innerTotal = total;
    }
    return (innerTotal, total); # (25, 10)
}
