fun recordPing () : unit = ()

fun verifyUnit () =
  let
    val done : unit = recordPing ()
  in
    done = ()
  end

val () =
  print (Bool.toString (verifyUnit ()) ^ "\n")
