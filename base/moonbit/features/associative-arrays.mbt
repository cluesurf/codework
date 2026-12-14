fn lookup_updated_score(name : String) -> Int? {
  let scores : Map[String, Int] = { "ada": 95, "lin": 88, "sam": 91 }
  scores["lin"] = 92
  scores.get(name)
}

fn main {
  println("\{lookup_updated_score("lin")} \{lookup_updated_score("ada")}")
}
