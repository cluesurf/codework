let apply_twice = fun transform value =>
  transform (transform value)
in
{
  added = apply_twice (fun x => x + 3) 4,
  doubled = apply_twice (fun x => x * 2) 3,
}
