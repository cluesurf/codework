let () =
  let small = Bigarray.Array1.create Bigarray.int8_signed Bigarray.c_layout 1 in
  small.{0} <- 127;
  let port = Bigarray.Array1.create Bigarray.int16_unsigned Bigarray.c_layout 1 in
  port.{0} <- 65535;
  let counter : int64 = 1_000_000_000_000L in
  let small_bytes = Bigarray.kind_size_in_bytes Bigarray.int8_signed in
  let port_bytes = Bigarray.kind_size_in_bytes Bigarray.int16_unsigned in
  let counter_bytes = Bigarray.kind_size_in_bytes Bigarray.int64 in
  assert (small_bytes = 1 && small.{0} = 127);
  assert (port_bytes = 2 && port.{0} = 65535);
  assert (counter_bytes = 8 && counter = 1_000_000_000_000L);
  Printf.printf "%d, %d, %d\n" small_bytes port_bytes counter_bytes
