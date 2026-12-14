let print_label : forall r. { label : String; r } -> String = fun item =>
  "Label is %{item.label}"
in
let product = {
  label = "Tea",
  price = 5,
}
in
{
  output = print_label product,
}
