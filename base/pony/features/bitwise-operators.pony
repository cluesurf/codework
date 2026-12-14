actor Main
  new create(env: Env) =>
    let mask_a: U8 = 0b1100
    let mask_b: U8 = 0b1010
    let bit_and: U8 = mask_a and mask_b
    let bit_or: U8 = mask_a or mask_b
    let bit_xor: U8 = mask_a xor mask_b
    let bit_not: U8 = (not mask_a) and 0b1111
    env.out.print(bit_and.string()) // 8
    env.out.print(bit_or.string())  // 14
    env.out.print(bit_xor.string()) // 6
    env.out.print(bit_not.string()) // 3
