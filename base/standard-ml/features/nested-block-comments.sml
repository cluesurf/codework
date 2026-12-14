fun activeValue () =
  let
    (* outer block comment disables an older branch
       (* inner block comment around a broken expression:
          val invalid = 1 + "text"
       *)
       val disabled = 99
    *)
  in
    42
  end

val () =
  print (Int.toString (activeValue ()) ^ "\n")
