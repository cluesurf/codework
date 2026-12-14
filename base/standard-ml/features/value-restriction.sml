val emptyList = []

fun usePureEmpty () =
  (1 :: emptyList, "a" :: emptyList)

(* Syntactic value [] generalizes polymorphically; ref [] is expansive
   and locks to a single monomorphic element type on first use. *)
fun demoValueRestriction () =
  let
    val box = ref []
    val () = box := [1]
    (* box := ["a"] fails at compile time under the value restriction. *)
    val (ints, strings) = usePureEmpty ()
  in
    (List.hd ints, List.hd strings, List.length (!box))
  end

val (n, s, len) = demoValueRestriction ()

val () =
  print (Int.toString n ^ ", " ^ s ^ ", " ^ Int.toString len ^ "\n")
