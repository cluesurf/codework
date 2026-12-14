Vec2 = Data.define(:x, :y) do
  def +(other)
    Vec2.new(x: x + other.x, y: y + other.y)
  end
end

sum = Vec2.new(x: 1, y: 2) + Vec2.new(x: 3, y: 4)
puts "#{sum.x}, #{sum.y}"
