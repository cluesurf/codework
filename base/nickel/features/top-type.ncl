let describe_any : Dyn -> String = fun value =>
  if std.is_string value then
    value
  else
    std.to_string value
in
{
  from_number = describe_any 42,
  from_string = describe_any "ok",
  from_bool = describe_any true,
}
