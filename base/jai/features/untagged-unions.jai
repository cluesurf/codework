#import "Basic";

Float_Bits :: union {
    f:    float32;
    bits: u32;
}

main :: () {
    value: Float_Bits;
    value.f = 1.0;
    print("bits=0x% size=%\n", formatInt(value.bits, base = 16), size_of(Float_Bits));
}
