[applyTwice(fn:lambda, value:integer) : integer ->
  funcall(fn, funcall(fn, value))]

[main() : integer ->
  let addThree := lambda[(x:integer), x + 3] in
    applyTwice(addThree, 4)] // 10
