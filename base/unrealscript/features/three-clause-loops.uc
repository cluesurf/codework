class PowerSum extends Object;

function int SumPowersOfTwo() {
    local int X, Total;
    Total = 0;
    for (X = 1; X < 100; X *= 2) {
        Total += X;
    }
    return Total;
}
