[firstOrDefault(items:list<X>, fallback:X) : X ->
  if (length(items) > 0) items[1] else fallback]

[main() : void ->
  let n := firstOrDefault(list<integer>(10, 20), 0),
      s := firstOrDefault(list<string>(), "none") in
    printf("~A ~A\n", n, s)]
