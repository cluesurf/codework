(* Blocks are delimited by explicit keywords such as struct/end and let/in/end. *)
structure Classifier = struct
  fun classifySign n =
    let
      val label =
        if n > 0 then "positive"
        else if n < 0 then "negative"
        else "zero"
    in
      label
    end
end

val () =
  print (
    Classifier.classifySign 5 ^ ", " ^
    Classifier.classifySign ~2 ^ ", " ^
    Classifier.classifySign 0 ^ "\n"
  )
