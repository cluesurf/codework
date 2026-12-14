val emptyList : 'a list = []

fun usePureEmpty () : int list * string list =
  (1 :: emptyList, "a" :: emptyList)

(* Syntactic value [] generalizes polymorphically, while ref [] is monomorphic
   under SML's value restriction so box cannot later hold strings. *)
val box : int list ref = ref []
val _ = box := [1]

val pureResult = usePureEmpty ()
val checked = (pureResult = ([1], ["a"])) andalso (!box = [1])
