datatype 'a box = Box of 'a

(* Type parameters exist only during type checking and are erased at runtime. *)
fun boxKind (Box _) = "Box"

fun sameRuntimeBox () =
  let
    val intBox : int box = Box 1
    val stringBox : string box = Box "a"
  in
    boxKind intBox = boxKind stringBox
  end

val () =
  print (Bool.toString (sameRuntimeBox ()) ^ "\n")
