class Rectangle
  attr_reader :width, :height, :area

  def initialize(width, height)
    raise ArgumentError, "dimensions must be positive" if width <= 0 || height <= 0
    @width = width
    @height = height
    @area = width * height
  end
end

rectangle = Rectangle.new(3, 6)
puts "#{rectangle.width} x #{rectangle.height} = #{rectangle.area}"

begin
  Rectangle.new(-1, 4)
rescue ArgumentError => error
  puts error.message
end
