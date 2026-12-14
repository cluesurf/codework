DynamicGreeter = Class.new do
  def initialize(name)
    @name = name
  end

  def greet
    "hi from #{@name}"
  end
end

puts DynamicGreeter.new("Ada").greet
puts DynamicGreeter.name
