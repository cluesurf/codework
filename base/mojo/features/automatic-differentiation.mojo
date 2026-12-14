@fieldwise_init
struct Dual(Copyable, Movable):
    var value: Float64
    var deriv: Float64

    fn __add__(self, other: Self) -> Self:
        return Self(self.value + other.value, self.deriv + other.deriv)

    fn __mul__(self, other: Self) -> Self:
        return Self(
            self.value * other.value,
            self.value * other.deriv + self.deriv * other.value,
        )


fn poly(x: Dual) -> Dual:
    return x * x * x + Dual(2.0, 0.0) * x


fn main():
    var result = poly(Dual(3.0, 1.0))
    print(result.value, result.deriv)
