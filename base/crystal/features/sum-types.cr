record Circle, radius : Float64
record Rectangle, width : Float64, height : Float64

alias Shape = Circle | Rectangle

def area(shape : Shape) : Float64
  case shape
  in Circle
    Math::PI * shape.radius * shape.radius
  in Rectangle
    shape.width * shape.height
  end
end

puts area(Circle.new(2.0)).round(5)
puts area(Rectangle.new(3.0, 4.0))
