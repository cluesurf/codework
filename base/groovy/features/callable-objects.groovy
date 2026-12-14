class LinearScale {
    final int factor
    final int offset

    LinearScale(int factor, int offset) {
        this.factor = factor
        this.offset = offset
    }

    int call(int input) {
        return factor * input + offset
    }
}

def scale = new LinearScale(3, 2)
assert scale(5) == 17
assert scale(0) == 2
println([scale(5), scale(0)])
