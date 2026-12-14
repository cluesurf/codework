unit Hashing {
  -- Renaming `double` to `times_two` in the .tacd sidecar never changes `quad`'s BLAKE3 hash.
  import times_two : Int -> Int
    from blake3:3a7bd3e2360a3d29eea436fcfb7e44c735d117c42d1c1835420b6b9942dd4f1b;

  export public double : Int -> Int =
    lambda x. @mul x 2;

  export public quad : Int -> Int =
    lambda x. times_two (times_two x);
}
