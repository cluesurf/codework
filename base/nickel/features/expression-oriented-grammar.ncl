let parity = fun number =>
  let label =
    if number % 2 == 0 then
      "even"
    else
      "odd"
  in
  label
in
{
  four = parity 4,
  seven = parity 7,
}
