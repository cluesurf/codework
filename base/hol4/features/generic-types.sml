fun firstOrDefault ([], fallback : 'a) : 'a = fallback
  | firstOrDefault (head :: _, _) = head

val firstNumber = firstOrDefault ([10, 20], 0)
val firstText = firstOrDefault ([], "none")

val checked = (firstNumber = 10) andalso (firstText = "none")
