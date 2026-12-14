let handle = match {
  { type = "click", x, .. } => x,
  _ => -1,
}
in
{
  click = handle { type = "click", x = 42, y = 9, timestamp = 1700 },
  hover = handle { type = "hover", x = 10 },
}
