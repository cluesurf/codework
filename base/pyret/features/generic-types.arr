fun first-or-default<T>(items :: List<T>, fallback :: T) -> T:
  cases (List<T>) items:
    | empty => fallback
    | link(first, _) => first
  end
where:
  first-or-default([list: 10, 20], 0) is 10
  first-or-default([list:], "none") is "none"
end
