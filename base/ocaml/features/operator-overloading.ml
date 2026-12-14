type vec2 = { x : int; y : int }

let ( +: ) left right = { x = left.x + right.x; y = left.y + right.y }

let sum = { x = 1; y = 2 } +: { x = 3; y = 4 }
