struct Vec2
  getter x : Int32
  getter y : Int32

  def initialize(@x : Int32, @y : Int32)
  end

  def +(other : Vec2) : Vec2
    Vec2.new(@x + other.x, @y + other.y)
  end
end

sum = Vec2.new(1, 2) + Vec2.new(3, 4)
puts "Vec2(#{sum.x}, #{sum.y})"
