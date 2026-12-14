int omegaCode = 0;

init {
  byte letter = 'A';
  c_code {
    now.omegaCode = (int)0x03A9;
  };
  assert(letter == 65 && omegaCode == 937)
}
