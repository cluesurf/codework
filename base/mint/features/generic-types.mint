module Lists {
  fun firstOrDefault (items : Array(a), fallback : a) : a {
    Array.first(items)
    |> Maybe.withDefault(fallback)
  }

  fun demo : Tuple(Number, String) {
    {firstOrDefault([10, 20], 0), firstOrDefault([], "none")}
  }
}
