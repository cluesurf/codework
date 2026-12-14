fun binding-demo() -> {Number; Number} block:
  base = 10
  next = base + 5
  var counter = 0
  counter := counter + 1
  counter := counter + 1
  {next; counter}
where:
  binding-demo() is {15; 2}
end
