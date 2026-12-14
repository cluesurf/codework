type 'a shape_ops = { name : 'a -> string; area : 'a -> int }
type any_shape = Any_shape : 'a shape_ops * 'a -> any_shape

let circle_ops : int shape_ops =
  { name = (fun _ -> "Circle"); area = (fun r -> int_of_float (Float.pi *. float_of_int (r * r))) }

let square_ops : int shape_ops =
  { name = (fun _ -> "Square"); area = (fun s -> s * s) }

let inspect_shape (ops : 'a shape_ops) (shape : 'a) =
  Printf.sprintf "%s area=%d" (ops.name shape) (ops.area shape)

let open_and_inspect (Any_shape (ops, shape)) = inspect_shape ops shape

let () =
  let circle = Any_shape (circle_ops, 3) in
  let square = Any_shape (square_ops, 4) in
  assert (open_and_inspect circle = "Circle area=28");
  assert (open_and_inspect square = "Square area=16");
  print_endline (open_and_inspect circle)
