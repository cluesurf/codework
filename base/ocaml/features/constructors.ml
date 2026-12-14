class rectangle initial_width initial_height =
  let computed_area = initial_width * initial_height in
  object
    val width : int = initial_width
    val height : int = initial_height
    val area : int = computed_area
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
