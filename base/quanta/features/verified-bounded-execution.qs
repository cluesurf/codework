contract PacketFilter {
  fn checksumHeader(header: [u8; 8]) -> u16 {
    let mut sum: u16 = 0;
    for i in 0..8 {
      sum = checked(sum + (header[i] as u16));
    }
    return sum;
  }

  entry verify_bounded() {
    // Bounded 8-step loop passes static gas/termination check;
    // unbounded while (x != 0) loops are rejected before loading.
    guard checksumHeader([1, 2, 3, 4, 5, 6, 7, 8]) == 36;
  }
}
