primitive ScoreCheck
  fun classify_score(score: I64): String =>
    var status: String
    if score >= 50 then
      status = "high"
    else
      status = "low"
    end
    // Omitting the else assignment is rejected: use of uninitialised variable.
    status

actor Main
  new create(env: Env) =>
    env.out.print(ScoreCheck.classify_score(72)) // high
    env.out.print(ScoreCheck.classify_score(30)) // low
