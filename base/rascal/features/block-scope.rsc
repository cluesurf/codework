module BlockScope

tuple[int, int] nestedTotals() {
    int total = 10;
    int innerTotal = 0;
    {
        int total = 25;
        innerTotal = total;
    }
    return <innerTotal, total>;
}
