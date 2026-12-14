OPENQASM 3.0;
defcalgrammar "openpulse";

extern addFast(int[32], int[32]) -> int[32];

cal {
  // Embedded target pulse-level calibration block
  port d0;
  frame drive_frame = newframe(d0, 5.0e9, 0.0);
}

int[32] a = 19;
int[32] b = 23;
int[32] fastSum = addFast(a, b);
