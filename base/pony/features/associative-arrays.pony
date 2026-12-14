use "collections"

primitive ScoreBook
  fun lookup_updated_score(key: String): I64 =>
    let scores = Map[String, I64]
    scores("ada") = 95
    scores("lin") = 88
    scores("sam") = 91
    scores("lin") = 92
    scores.get_or_else(key, -1)

actor Main
  new create(env: Env) =>
    env.out.print(ScoreBook.lookup_updated_score("lin").string()) // 92
    env.out.print(ScoreBook.lookup_updated_score("ada").string()) // 95
