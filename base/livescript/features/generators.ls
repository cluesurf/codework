fibonacci = ->*
  [a, b] = [0, 1]
  loop
    yield a
    [a, b] = [b, a + b]

gen = fibonacci!
first-six = [gen.next!.value for til 6]
console.log first-six
