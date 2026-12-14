var leftShift = 3 << 2
var arithRight = (-16 / (1 << 2)).floor
var logicalRight = (-16) >> 2 // Wren >> shifts 32-bit unsigned bits
System.print([leftShift, arithRight, logicalRight])
