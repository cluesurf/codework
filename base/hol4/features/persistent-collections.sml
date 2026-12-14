fun deriveVersion (base : int list, item : int) : int list * int list =
  let
    val next = base @ [item]
  in
    (base, next)
  end

val base = [1, 2, 3]
val (original, appended) = deriveVersion (base, 4)
val prepended = 0 :: base

val checked =
  (original = [1, 2, 3])
  andalso (appended = [1, 2, 3, 4])
  andalso (prepended = [0, 1, 2, 3])
