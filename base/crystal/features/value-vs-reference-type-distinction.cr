struct PointStruct
  property x : Int32

  def initialize(@x : Int32)
  end
end

class PointClass
  property x : Int32

  def initialize(@x : Int32)
  end
end

original_struct = PointStruct.new(1)
copy_struct = original_struct
copy_struct.x = 99

original_class = PointClass.new(1)
copy_class = original_class
copy_class.x = 99

puts "struct: original=#{original_struct.x}, copy=#{copy_struct.x}"
puts "class: original=#{original_class.x}, copy=#{copy_class.x}"
