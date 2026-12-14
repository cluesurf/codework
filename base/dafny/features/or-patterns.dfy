predicate IsWeekend(day: string)
{
  match day
  case "Sat" | "Sun" => true
  case _ => false
}

method Main() {
  assert IsWeekend("Sat");
  assert IsWeekend("Sun");
  assert !IsWeekend("Mon");
  print IsWeekend("Sat"), ", ", IsWeekend("Sun"), ", ", IsWeekend("Mon"), "\n";
}
