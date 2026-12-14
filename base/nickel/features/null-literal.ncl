let nickname = null in
let display_name = fun value =>
  if value == null then
    "guest"
  else
    value
in
{
  absent = display_name nickname,
  present = display_name "Ada",
}
