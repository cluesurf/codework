firstOrDefault : forall t. (List(t), t) ->{} t
firstOrDefault(items, fallback) = match items {
  | [] -> fallback
  | [head, .._] -> head
}

first-num = firstOrDefault([10, 20], 0)
first-str = firstOrDefault([], "none")
