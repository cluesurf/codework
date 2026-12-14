contract WrappingBytes {
  entry verify_wrapping() {
    let wrappedAdd: u8 = wrapping_add(250, 10);
    let wrappedSub: u8 = wrapping_sub(2, 5);
    guard wrappedAdd == 4;
    guard wrappedSub == 253;
    emit WrappedResults(wrappedAdd, wrappedSub);
  }

  event WrappedResults(sum: u8, diff: u8);
}
