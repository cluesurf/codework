module ExpressionBlocks

area : Int
area =
  let width = 6
      height = 7
  in width * height

-- `width` and `height` are confined to the let-block and unbound outside it.
