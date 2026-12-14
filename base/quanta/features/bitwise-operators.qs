contract BitMasks {
  entry verify_bitwise() {
    let maskA: u8 = 0b1100;
    let maskB: u8 = 0b1010;
    let andVal: u8 = maskA & maskB;
    let orVal: u8 = maskA | maskB;
    let xorVal: u8 = maskA ^ maskB;
    let notVal: u8 = (~maskA) & 0b1111;
    guard andVal == 8;
    guard orVal == 14;
    guard xorVal == 6;
    guard notVal == 3;
  }
}
