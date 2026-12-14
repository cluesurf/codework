module ExpressionOrientedGrammar

parity : Int -> String
parity n =
  let label = if mod n 2 == 0 then "even" else "odd"
  in label

evenLabel : String
evenLabel = parity 4

oddLabel : String
oddLabel = parity 7
