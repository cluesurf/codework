base = 10
add_base = ->(x : Int32) { x + base }

def invoke_with_shadow(fn : Int32 -> Int32) : Int32
  base = 100
  fn.call(5)
end

puts invoke_with_shadow(add_base)
