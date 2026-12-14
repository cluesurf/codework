datatype node = Node of { value : string, next : node option ref }

fun makeNode (label : string) : node =
  Node { value = label, next = ref NONE }

fun link (Node { value = _, next }, target : node) : unit =
  next := SOME target

val tail = makeNode "tail"
val middle = makeNode "middle"
val head = makeNode "head"
val _ = (link (head, middle); link (middle, tail))

val _ =
  let
    val orphanA = makeNode "orphanA"
    val orphanB = makeNode "orphanB"
  in
    link (orphanA, orphanB);
    link (orphanB, orphanA)
  end

(* Poly/ML tracing collector reclaims unreachable cycles while keeping head live. *)
val _ = PolyML.fullGC ()

fun thirdValue (Node { value = _, next = ref (SOME (Node { value = _, next = ref (SOME (Node { value, next = _ })) })) }) = value
  | thirdValue _ = ""

val survived = thirdValue head
val checked = (survived = "tail")
