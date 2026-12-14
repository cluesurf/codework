fun pairIdentity () : int * string =
  let
    val id = fn x => x
  in
    (id 42, id "ok")
  end

val result = pairIdentity ()
val checked = (result = (42, "ok"))
