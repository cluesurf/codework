// Pony represents compile-time constants using zero-state primitives.
primitive MaxRetries
  fun apply(): U32 => 3

primitive RetryBudget
  fun total_attempts(extra: U32): U32 =>
    MaxRetries() + extra

actor Main
  new create(env: Env) =>
    env.out.print(RetryBudget.total_attempts(2).string()) // 5
