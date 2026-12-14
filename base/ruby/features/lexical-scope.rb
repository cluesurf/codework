base = 10
add_base = ->(value) { value + base }

def call_with_local_base(function)
  base = 100
  function.call(5)
end

puts call_with_local_base(add_base)
