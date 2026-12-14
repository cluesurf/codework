#import "Basic";

main :: () {
    left_shift:  s32 = 3 << 2;
    arith_right: s32 = -16 >> 2;
    signed_bits: s32 = -16;
    unsigned_bits := cast,no_check(u32) signed_bits;
    logical_right := unsigned_bits >> 2;
    print("left=% arith=% logical=%\n", left_shift, arith_right, logical_right);
}
