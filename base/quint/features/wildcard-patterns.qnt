module wildcard_patterns {
  type Triple[a] = Triple((a, a, a))

  pure def selectMiddle(x: a, y: a, z: a, pick: (a, a, a) => a): a =
    pick(x, y, z)

  pure def middle(triple: Triple[a]): a =
    match triple {
      | Triple(t) => selectMiddle(t._1, t._2, t._3, (_, y, _) => y)
    }

  run wildcardTest = {
    assert(middle(Triple((1, 42, 9))) == 42 and middle(Triple(("a", "b", "c"))) == "b")
  }
}
