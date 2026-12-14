class HalvingCounter extends Object;

function int Halvings(int N) {
    local int Steps;
    Steps = 0;
    while (N > 1) {
        N = N / 2;
        Steps++;
    }
    return Steps;
}
