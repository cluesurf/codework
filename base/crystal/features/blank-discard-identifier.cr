def second_value(pair : {A, B}) : B forall A, B
  _, second = pair
  second
end

puts second_value({10, 42})
puts second_value({"skip", "keep"})
