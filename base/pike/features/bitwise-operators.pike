int main() {
    int mask_a = 0b1100;
    int mask_b = 0b1010;
    int masked_not = (~mask_a) & 0b1111;
    write("and=%d or=%d xor=%d not=%d\n",
          mask_a & mask_b,
          mask_a | mask_b,
          mask_a ^ mask_b,
          masked_not);
    return 0;
}
