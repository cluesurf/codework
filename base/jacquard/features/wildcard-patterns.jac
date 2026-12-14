middle : forall a, b, c. ((a, b, c)) ->{} b
middle(triple) = match triple {
  | (_, y, _) -> y
}

second = middle((1, "center", true))
