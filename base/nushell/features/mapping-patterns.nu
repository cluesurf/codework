def handle [event: record]: nothing -> int {
  match $event {
    { type: "click", x: $x } => $x
    _ => -1
  }
}

print (handle { type: "click", x: 42, y: 9 })
print (handle { type: "hover", x: 10 })
