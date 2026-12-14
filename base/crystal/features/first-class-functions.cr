def add_one(x : Int32) : Int32
  x + 1
end

def square(x : Int32) : Int32
  x * x
end

def apply_all(ops : Array(Int32 -> Int32), value : Int32) : Int32
  ops.reduce(value) { |acc, fn| fn.call(acc) }
end

pipeline = [->add_one(Int32), ->square(Int32)]
puts apply_all(pipeline, 3)
