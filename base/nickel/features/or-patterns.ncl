let is_weekend = match {
  "Sat" or "Sun" => true,
  _ => false,
}
in
{
  sat = is_weekend "Sat",
  sun = is_weekend "Sun",
  mon = is_weekend "Mon",
}
