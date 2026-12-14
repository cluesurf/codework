module generic_types {
  pure def firstOrDefault(items: List[a], fallback: a): a =
    if (items.length() > 0) items[0] else fallback

  run genericTypesTest = {
    assert(firstOrDefault([10, 20], 0) == 10 and firstOrDefault([], "none") == "none")
  }
}
