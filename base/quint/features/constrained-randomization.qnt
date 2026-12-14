module constrained_randomization {
  type Packet = { length: int }

  pure val legalLengths: Set[int] = 8.to(64).filter(n => n % 4 == 0)

  var packets: List[Packet]

  action init = { packets' = [] }

  action samplePacket = {
    nondet len = legalLengths.oneOf()
    packets' = packets.append({ length: len })
  }

  val allLegal: bool = packets.indices().forall(i =>
    packets[i].length >= 8 and packets[i].length <= 64 and packets[i].length % 4 == 0
  )

  // Run with a fixed seed via: quint test --seed=42 constrained-randomization.qnt
  run fivePacketsTest = {
    init
      .then(5.reps(_ => samplePacket))
      .then(assert(packets.length() == 5 and allLegal))
  }
}
