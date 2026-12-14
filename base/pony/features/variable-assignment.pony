primitive ScoreTracker
  fun compute_score(): I64 =>
    var score: I64 = 10
    score = score + 15
    score = 40
    score

actor Main
  new create(env: Env) =>
    env.out.print(ScoreTracker.compute_score().string()) // 40
