primitive ActiveConfig
  fun active_value(): I64 =>
    /*
      Outer comment wrapping an old formula:
      /* let obsolete: I64 = (10 * 3) + 12 */
      Inner block comments close cleanly without ending this outer comment.
    */
    42

actor Main
  new create(env: Env) =>
    env.out.print(ActiveConfig.active_value().string()) // 42
