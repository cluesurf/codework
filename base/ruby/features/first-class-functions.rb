add_one = ->(value) { value + 1 }
square = ->(value) { value * value }

def apply_all(functions, initial)
  functions.reduce(initial) { |result, function| function.call(result) }
end

operations = [add_one, square]
puts apply_all(operations, 3)
