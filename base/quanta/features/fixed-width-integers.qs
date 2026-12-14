contract FixedWidths {
  entry inspect_widths() {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1000000000000;
    guard size_of::<i8>() == 1;
    guard size_of::<u16>() == 2;
    guard size_of::<i64>() == 8;
    emit WidthsChecked(small, port, counter);
  }

  event WidthsChecked(small: i8, port: u16, counter: i64);
}
