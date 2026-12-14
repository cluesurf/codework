(* MLKit implements Tofte-Talpin region inference (`mlkit -region_profiling`):
   nodes created inside sumInRegion share a lexical region and are bulk-freed
   when the scope returns rather than escaping the region. *)
datatype node = Node of { value : int, next : node option }

fun sumInRegion () =
  let
    val second = Node { value = 8, next = NONE }
    val first = Node { value = 7, next = SOME second }
    fun sumNodes NONE = 0
      | sumNodes (SOME (Node { value, next })) = value + sumNodes next
  in
    sumNodes (SOME first)
  end

val () =
  print (Int.toString (sumInRegion ()) ^ "\n")
