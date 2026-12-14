let step_on_value = fun slot =>
  if std.is_number slot then
    slot + 5
  else
    std.string.length slot
in
{
  dynamic_sequence = [step_on_value 10, step_on_value "ten"],
}
