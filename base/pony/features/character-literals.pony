primitive Characters
  fun code_point(character: U32): U32 =>
    character

actor Main
  new create(env: Env) =>
    // Single-quoted ASCII character literals evaluate directly to integer code points.
    let letter: U32 = 'A'
    // Multi-byte Unicode scalar values decode cleanly to U32 via String.utf32.
    let omega: U32 =
      try
        (let code, _) = "Ω".utf32(0)?
        code
      else
        0
      end
    env.out.print(Characters.code_point(letter).string()) // 65
    env.out.print(Characters.code_point(omega).string())  // 937
