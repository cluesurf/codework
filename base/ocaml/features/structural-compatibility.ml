let print_label (item : < label : string ; .. >) =
  "Label is " ^ item#label

class product label price =
  object
    method label : string = label
    method price : int = price
  end

let () =
  let tea = new product "Tea" 5 in
  assert (print_label tea = "Label is Tea");
  print_endline (print_label tea)
