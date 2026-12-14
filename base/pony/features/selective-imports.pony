// Aliasing a package keeps its exports out of the local namespace so only
// explicitly selected members are surfaced locally.
use stats = "stats"

primitive SelectedStats
  fun min(a: I64, b: I64): I64 =>
    stats.Stats.min(a, b)

  fun max(a: I64, b: I64): I64 =>
    stats.Stats.max(a, b)

actor Main
  new create(env: Env) =>
    env.out.print(SelectedStats.min(3, 7).string()) // 3
    env.out.print(SelectedStats.max(3, 7).string()) // 7
    // abs(-3) // compile error: `abs` is not imported into this scope
