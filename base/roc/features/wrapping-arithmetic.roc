module [wrapping_add, wrapping_sub]

wrapping_add : U8, U8 -> U8
wrapping_add = |left, right|
    Num.add_wrap(left, right)

wrapping_sub : U8, U8 -> U8
wrapping_sub = |left, right|
    Num.sub_wrap(left, right)

expect wrapping_add(250u8, 10u8) == 4u8
expect wrapping_sub(2u8, 5u8) == 253u8
