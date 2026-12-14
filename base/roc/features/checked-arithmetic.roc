module [checked_add]

checked_add : U8, U8 -> Result U8 [Overflow]
checked_add = |left, right|
    Num.add_checked(left, right)

expect checked_add(200u8, 50u8) == Ok(250u8)
expect checked_add(250u8, 10u8) == Err(Overflow)
