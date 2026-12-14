int *report_widths() {
  int small = 127;
  int port = 65535;
  int counter = 1000000000000;
  buffer b1 = allocate_buffer(1);
  buffer b2 = allocate_buffer(2);
  buffer b8 = allocate_buffer(8);
  return ({ sizeof(b1), sizeof(b2), sizeof(b8) });
}
