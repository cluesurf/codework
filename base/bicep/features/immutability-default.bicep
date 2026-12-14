// All Bicep var and param bindings are immutable by default
var base = 10
var next = base + 5
var counterStep1 = 1
var counterStep2 = counterStep1 + 1

output summary object = {
  base: base
  next: next
  counter: counterStep2
}
