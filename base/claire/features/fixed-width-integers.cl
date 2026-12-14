Int8 :: (-128 .. 127)
UInt16 :: (0 .. 65535)

[main() : void ->
  let small:Int8 := 127,
      port:UInt16 := 65535,
      counter:integer := 1000000000000 in
    printf("~A (1B), ~A (2B), ~A (8B)\n", small, port, counter)]
