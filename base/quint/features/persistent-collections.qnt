module persistent_collections {
  pure def deriveVersion(base: List[int], item: int): (List[int], List[int]) = {
    val next = base.append(item)
    (base, next)
  }

  run persistentCollectionsTest = {
    assert(deriveVersion([1, 2, 3], 4) == ([1, 2, 3], [1, 2, 3, 4]))
  }
}
