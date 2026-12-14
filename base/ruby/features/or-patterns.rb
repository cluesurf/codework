def weekend?(day)
  case day
  in "Sat" | "Sun"
    true
  else
    false
  end
end

puts weekend?("Sat")
puts weekend?("Sun")
puts weekend?("Mon")
