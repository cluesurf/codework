record Point, x : Int32, y : Int32 do
  def to_tuple : {Int32, Int32}
    {@x, @y}
  end
end

point = Point.new(3, 4)
x, y = point.to_tuple
name, score = {"Ada", 42}

puts "x=#{x}, y=#{y}"
puts "name=#{name}, score=#{score}"
