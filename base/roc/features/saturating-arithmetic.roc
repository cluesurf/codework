module [saturating_add, saturating_sub]

saturating_add : U8, U8 -> U8
saturating_add = |left, right|
    Num.add_saturated(left, right)

saturating_sub : U8, U8 -> U8
saturating_sub = |left, right|
    Num.sub_saturated(left, right)

expect saturating_add(250u8, 20u8) == 255u8
expect saturating_sub(5u8, 12u8) == 0u8
