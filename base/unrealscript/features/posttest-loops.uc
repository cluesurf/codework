class DigitCounter extends Object;

function int CountDigits(int N) {
    local int Digits;
    Digits = 0;
    do {
        N = N / 10;
        Digits++;
    } until (N == 0);
    return Digits;
}
