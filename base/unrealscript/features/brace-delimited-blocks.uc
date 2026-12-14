class BoundsUtil extends Object;

function int ClampRange(int Value, int Low, int High) {
    if (Value < Low) {
        return Low;
    }
    if (Value > High) {
        return High;
    }
    return Value;
}
