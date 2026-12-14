use "collections"

primitive ScoreLookup
  fun find_score(scores: Map[String, I64] box, key: String): I64 ? =>
    scores(key)?

actor Main
  new create(env: Env) =>
    let scores = Map[String, I64]
    scores("ada") = 95
    let ada_score: I64 = try ScoreLookup.find_score(scores, "ada")? else -1 end
    let missing: I64 = try ScoreLookup.find_score(scores, "missing")? else -1 end
    env.out.print(ada_score.string()) // 95
    env.out.print(missing.string())   // -1
