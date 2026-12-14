parityLabel = (n) ->
  label = if n % 2 is 0 then "even" else "odd"
  label

console.log parityLabel(4), parityLabel(7)
