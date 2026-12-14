(* MLton tracing GC reclaims unreachable cycles while keeping reachable chains. *)
datatype node = Node of { value : string, next : node option ref }

fun makeNode (value, next) = Node { value = value, next = ref next }

val tail = makeNode ("tail", NONE)
val head = makeNode ("head", SOME (makeNode ("middle", SOME tail)))

val orphanWeak =
  let
    val orphanA = makeNode ("a", NONE)
    val orphanB = makeNode ("b", SOME orphanA)
    val Node { value = _, next = nextA } = orphanA
    val () = nextA := SOME orphanB
  in
    MLton.Weak.new orphanA
  end

val () = MLton.GC.collect ()

fun followTail (Node { value, next }) =
  case !next of
    NONE => value
  | SOME nextNode => followTail nextNode

val () =
  print (
    "tail=" ^ followTail head ^
    " orphan_alive=" ^ Bool.toString (Option.isSome (MLton.Weak.get orphanWeak)) ^ "\n"
  )
