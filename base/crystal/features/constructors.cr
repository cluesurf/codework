class Rectangle
  getter width : Int32
  getter height : Int32
  getter area : Int32

  def initialize(@width : Int32, @height : Int32)
    raise ArgumentError.new("dimensions must be positive") if @width <= 0 || @height <= 0
    @area = @width * @height
  end
end

rect = Rectangle.new(3, 6)
puts "#{rect.width}x#{rect.height} area=#{rect.area}"

begin
  Rectangle.new(-1, 4)
rescue ex : ArgumentError
  puts ex.message
end
