#import "Basic";

main :: () {
    mask_a: u8 = 0b1100;
    mask_b: u8 = 0b1010;
    and_value := mask_a & mask_b;
    or_value  := mask_a | mask_b;
    xor_value := mask_a ^ mask_b;
    not_value := (~mask_a) & 0b1111;
    print("and=% or=% xor=% not=%\n", and_value, or_value, xor_value, not_value);
}
