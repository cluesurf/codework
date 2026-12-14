@0xf99742b22bedc16f;

# Cap'n Proto supports decimal, leading-zero octal, and 0x hexadecimal literals.
const decimalFortyTwo :UInt32 = 42;
const octalFortyTwo :UInt32 = 052;
const hexFortyTwo :UInt32 = 0x2A;
const hexOctet :Data = 0x"2a";

struct RadixSample {
  decimal @0 :UInt32 = 42;
  octal @1 :UInt32 = 052;
  hexadecimal @2 :UInt32 = 0x2A;
}

const allEqualFortyTwo :RadixSample = (
  decimal = .decimalFortyTwo,
  octal = .octalFortyTwo,
  hexadecimal = .hexFortyTwo
);
