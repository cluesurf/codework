def is_weekend(day : String) : Bool
  case day
  when "Sat", "Sun"
    true
  else
    false
  end
end

puts is_weekend("Sat")
puts is_weekend("Sun")
puts is_weekend("Mon")
