module code {
  pure def isSorted(xs: List[int]): bool = {
    if (xs.length() <= 1) true
    else 0.to(xs.length() - 2).forall(i => xs[i] <= xs[i + 1])
  }

  pure def countOf(xs: List[int], target: int): int =
    xs.foldl(0, (acc, elem) => if (elem == target) acc + 1 else acc)

  pure def sortedInsert(xs: List[int], key: int): List[int] = {
    val state = xs.foldl(
      { inserted: false, result: List() },
      (acc, elem) =>
        if (not(acc.inserted) and key <= elem)
          { inserted: true, result: acc.result.append(key).append(elem) }
        else
          { inserted: acc.inserted, result: acc.result.append(elem) }
    )
    if (state.inserted) state.result else state.result.append(key)
  }

  pure def preservesMembership(xs: List[int], key: int, ys: List[int]): bool = {
    val candidates = ys.indices().map(i => ys[i]).union(Set(key))
    ys.length() == xs.length() + 1 and
      candidates.forall(v =>
        countOf(ys, v) == countOf(xs, v) + (if (v == key) 1 else 0)
      )
  }
}
