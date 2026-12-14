let () = {
  let small = Bigarray.Array1.create(Bigarray.int8_signed, Bigarray.c_layout, 1);
  Bigarray.Array1.set(small, 0, 127);
  let port = Bigarray.Array1.create(Bigarray.int16_unsigned, Bigarray.c_layout, 1);
  Bigarray.Array1.set(port, 0, 65535);
  let counter: int64 = 1_000_000_000_000L;
  let smallBytes = Bigarray.kind_size_in_bytes(Bigarray.int8_signed);
  let portBytes = Bigarray.kind_size_in_bytes(Bigarray.int16_unsigned);
  let counterBytes = Bigarray.kind_size_in_bytes(Bigarray.int64);
  assert(smallBytes == 1 && Bigarray.Array1.get(small, 0) == 127);
  assert(portBytes == 2 && Bigarray.Array1.get(port, 0) == 65535);
  assert(counterBytes == 8 && counter == 1_000_000_000_000L);
  Printf.printf("%d, %d, %d\n", smallBytes, portBytes, counterBytes);
};
