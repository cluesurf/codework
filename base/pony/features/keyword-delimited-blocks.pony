primitive SignClassifier
  fun classify_sign(n: I64): String =>
    if n > 0 then
      "positive"
    elseif n < 0 then
      "negative"
    else
      "zero"
    end

actor Main
  new create(env: Env) =>
    env.out.print(SignClassifier.classify_sign(5))  // positive
    env.out.print(SignClassifier.classify_sign(-2)) // negative
    env.out.print(SignClassifier.classify_sign(0))  // zero
