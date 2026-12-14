open util/integer

fun describe[value: Int]: String {
  value = 7 implies "int: 7" else "int: other"
}

fun describe[value: String]: String {
  value = "ok" implies "text: ok" else "text: other"
}

fun describe[first, second: Int]: String {
  add[first, second] = 5 implies "pair: 5" else "pair: other"
}

pred checkOverloads {
  describe[7] = "int: 7"
  describe["ok"] = "text: ok"
  describe[2, 3] = "pair: 5"
}

run checkOverloads for 5 Int
