fn main() {
    let first: complex = 3.0 + 4.0i;
    let second: complex = 1.0 - 2.0i;
    let sum: complex = first + second;
    let product: complex = first * second;
    let magnitude: float = abs(first);
    print(sum);
    print(product);
    print(magnitude);
}
