type color = #red | #green | #blue

def colors : [3]color =
  [
    #red,
    #green,
    #blue,
  ]

def join_two (
  first: []u8,
  second: []u8,
) : []u8 =
  first ++ "-" ++ second

entry main : (i64, []u8) =
  (
    length colors,
    join_two (
      "red",
      "blue",
    ),
  )
