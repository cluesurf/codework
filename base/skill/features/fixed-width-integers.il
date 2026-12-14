; Fixed-width integer ranges and byte widths in SKILL
let((small port counter)
  small = 127
  port = 65535
  counter = 1000000000
  printf("int8=%d(1B) uint16=%d(2B) fixnum=%d(4B)\n" small port counter)
)
