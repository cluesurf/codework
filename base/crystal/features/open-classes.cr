struct Int
  def even_number? : Bool
    self % 2 == 0
  end
end

puts 4.even_number?
puts 7.even_number?
