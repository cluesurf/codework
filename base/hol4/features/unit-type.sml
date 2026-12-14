fun recordPing () : unit = ()

fun verifyUnit () : bool =
  let
    val done : unit = recordPing ()
  in
    done = ()
  end

val ok = verifyUnit ()
