module [small, wide, ratio]

small : U8
small = 255u8

wide : I64
wide = 1000i64

ratio : F32
ratio = 0.5f32

expect small == 255u8
expect wide == 1000i64
expect ratio == 0.5f32
