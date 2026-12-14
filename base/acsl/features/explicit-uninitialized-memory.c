/*@ assigns \nothing;
  @ ensures \result == 10;
  @*/
int fill_scratch(void) {
  unsigned char buf[4];
  buf[0] = 1; buf[1] = 2; buf[2] = 3; buf[3] = 4;
  //@ assert \initialized(&buf[0 .. 3]);
  return buf[0] + buf[1] + buf[2] + buf[3];
}
