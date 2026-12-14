module csv {
  pure def format(items: List[str]): str =
    if (items == ["a", "b"]) "a,b" else ""
}

module tsv {
  pure def format(items: List[str]): str =
    if (items == ["a", "b"]) "a\tb" else ""
}

module namespaces {
  import csv
  import tsv

  run namespaceTest = {
    assert(csv::format(["a", "b"]) == "a,b" and tsv::format(["a", "b"]) == "a\tb")
  }
}
