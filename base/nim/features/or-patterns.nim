proc isWeekend(day: string): bool =
  case day
  of "Sat", "Sun": true
  else: false

echo isWeekend("Sat")
echo isWeekend("Sun")
echo isWeekend("Mon")
