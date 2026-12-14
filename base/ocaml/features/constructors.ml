class rectangle width height =
  object
    val width : int = width
    val height : int = height
    val area : int = width * height
    initializer
      if width <= 0 || height <= 0 then
        invalid_arg "dimensions must be positive"
    method width = width
    method height = height
    method area = area
  end

let () =
  let valid = new rectangle 3 6 in
  assert (valid#width = 3 && valid#height = 6 && valid#area = 18);
  let rejected =
    try
      ignore (new rectangle (-1) 4);
      false
    with Invalid_argument _ -> true
  in
  assert rejected
