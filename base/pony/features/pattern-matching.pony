primitive Grading
  fun classify_score(score: I64): String =>
    match score
    | 100 => "perfect"
    | let s: I64 if (s >= 80) and (s <= 99) => "strong"
    | let s: I64 if (s >= 60) and (s <= 79) => "passing"
    else
      "retry"
    end

actor Main
  new create(env: Env) =>
    for score in [as I64: 100; 88; 65; 42].values() do
      env.out.print(Grading.classify_score(score))
    end
