OPENQASM 3.0;

def dot_product_8(
    readonly array[int[64], 8] left,
    readonly array[int[64], 8] right
) -> int[64] {
    int[64] total = 0;
    for uint[32] index in [0:7] {
        total += left[index] * right[index];
    }
    return total;
}
