fun deriveVersion (base, extra) =
  (base, base @ [extra])

val (original, extended) = deriveVersion ([1, 2, 3], 4)

(* Immutable lists share tails structurally in O(1) on cons. *)
val sharedTail = [2, 3, 4]
val versionA = 1 :: sharedTail
val versionB = 0 :: sharedTail

val () =
  print (
    Int.toString (List.length original) ^ " -> " ^
    Int.toString (List.length extended) ^ ", heads=" ^
    Int.toString (List.hd versionA) ^ "/" ^
    Int.toString (List.hd versionB) ^ "\n"
  )
