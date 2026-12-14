comment Packed bit-width record fields guarantee exact integer widths;
vars cons_w dest_w is_w small_f port_f counter_f packed;
recordfns("widths", [8 16 64]) -> dest_w -> cons_w -> is_w
  -> counter_f -> port_f -> small_f;
cons_w(127, 65535, 1000000000000) -> packed;
small_f(packed) =>
port_f(packed) =>
counter_f(packed) =>
