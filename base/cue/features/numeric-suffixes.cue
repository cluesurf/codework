// CUE supports SI multiplier suffixes on literals alongside exact bit-width numeric bounds.
kiloBytes: 4K   // 4000
mebiBytes: 2Mi  // 2097152
gigaBytes: 1.5G // 1500000000

small: uint8 & 255
wide:  int64 & 1000
ratio: float32 & 0.5
