unit Widths {
  export public small : Int8 = 127;
  export public port : UInt16 = 65535;
  export public counter : Int64 = 1_000_000_000_000;

  -- Exact byte widths across platforms: (1, 2, 8).
  export public byte_sizes : (Int, Int, Int) =
    (@sizeof Int8, @sizeof UInt16, @sizeof Int64);
}
