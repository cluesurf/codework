let is_ready = true in
let has_error = false in
{
  ready_and_clean = is_ready && !has_error,
  blocked = !is_ready || has_error,
  comparison = false || (3 > 5),
  true_is_bool = std.is_bool true,
  number_is_bool = std.is_bool 1,
}
