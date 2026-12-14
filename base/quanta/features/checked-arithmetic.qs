contract CheckedBytes {
  fn addChecked(left: u8, right: u8) -> u8 {
    return checked(left + right);
  }

  entry verify_checked() {
    let safeSum: u8 = addChecked(200, 50);
    guard safeSum == 250;
    // addChecked(250, 10) traps on u8 overflow above 255
    emit CheckedSum(safeSum);
  }

  event CheckedSum(value: u8);
}
