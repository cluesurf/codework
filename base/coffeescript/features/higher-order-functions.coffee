applyTwice = (fn, value) ->
  fn fn value

console.log applyTwice ((x) -> x + 3), 4
