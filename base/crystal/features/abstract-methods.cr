abstract class Shape
  abstract def area : Float64

  def summary : String
    "area=#{area}"
  end
end

class Rectangle < Shape
  def initialize(@width : Float64, @height : Float64)
  end

  def area : Float64
    @width * @height
  end
end

puts Rectangle.new(4.0, 5.0).summary
