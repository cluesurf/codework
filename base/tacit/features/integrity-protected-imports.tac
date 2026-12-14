unit Verified {
  -- Pinned to the normalized cryptographic hash of `./constants`; any edit aborts the load.
  import base_rate : Int
    from blake3:8f434346648f6b96df89dda901c5176b10a6d83961dd3c1ac88b59b2dc327aa4;

  export public compute_fee : Int -> Int =
    lambda units. @mul units base_rate;
}
