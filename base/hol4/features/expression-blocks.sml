val area : int =
  let
    val width = 6
    val height = 7
  in
    width * height
  end

(* width and height are local to the let-in-end block and unbound here. *)
val checked = (area = 42)
