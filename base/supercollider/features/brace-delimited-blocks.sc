(
var clamp = { |value, low, high|
    if (value < low) {
        low
    } {
        if (value > high) {
            high
        } {
            value
        }
    }
};
[clamp.value(-5, 0, 10), clamp.value(4, 0, 10), clamp.value(20, 0, 10)].postln;
)
