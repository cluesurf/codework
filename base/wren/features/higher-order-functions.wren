var applyTwice = Fn.new { |fn, value|
  return fn.call(fn.call(value))
}

System.print(applyTwice.call(Fn.new { |x| x + 3 }, 4))
