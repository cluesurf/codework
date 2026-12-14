module BigInts

int pow2(int exp) {
    int res = 1;
    for (int _ <- [0..exp]) {
        res *= 2;
    }
    return res;
}

int factorial(int n) = (1 | it * k | int k <- [1..n + 1]);

tuple[int, int] demoBigInts() = <pow2(100), factorial(30)>;
