# Tagged sum type using immutable Data variants and RBS union annotation (Circle | Rectangle):
Circle = Data.define(:radius)
Rectangle = Data.define(:width, :height)

#: (Circle | Rectangle) -> Float
def area(shape)
  case shape
  when Circle
    Math::PI * shape.radius * shape.radius
  when Rectangle
    shape.width * shape.height
  else
    raise TypeError, "unexpected shape: #{shape.class}"
  end
end

puts format("%.5f", area(Circle.new(radius: 2.0)))
puts format("%.1f", area(Rectangle.new(width: 3.0, height: 4.0)))
