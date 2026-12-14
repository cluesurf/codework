unit StatsConsumer {
  -- Imports only `min` and `max`; `abs` remains unbound in this unit.
  import min : Int -> Int -> Int
    from blake3:a1b2c3d4e5f60718293a4b5c6d7e8f90a1b2c3d4e5f60718293a4b5c6d7e8f90;

  import max : Int -> Int -> Int
    from blake3:102030405060708090a0b0c0d0e0f001102030405060708090a0b0c0d0e0f001;

  export public bounds : (Int, Int) =
    (min 3 7, max 3 7);
}
