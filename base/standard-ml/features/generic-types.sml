fun firstOrDefault ([], fallback) = fallback
  | firstOrDefault (head :: _, _) = head

val firstNum = firstOrDefault ([10, 20], 0)
val firstText = firstOrDefault ([], "none")

val () =
  print (Int.toString firstNum ^ ", " ^ firstText ^ "\n")
