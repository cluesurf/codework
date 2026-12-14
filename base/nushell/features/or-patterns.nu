def is-weekend [day: string]: nothing -> bool {
  match $day {
    "Sat" | "Sun" => true
    _ => false
  }
}

print (is-weekend "Sat")
print (is-weekend "Sun")
print (is-weekend "Mon")
