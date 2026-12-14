macro swap(a, b)
  %temp = {{a}}
  {{a}} = {{b}}
  {{b}} = %temp
end

temp = 10
other = 25
swap(temp, other)
puts "temp=#{temp}, other=#{other}"
