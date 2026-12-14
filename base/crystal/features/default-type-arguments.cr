class Container(T)
  getter value : T

  def initialize(@value : T)
  end
end

def make_container(value = "ready")
  Container.new(value)
end

default_box = make_container
inferred_box = Container.new("ready")
typed_box = Container(Int32).new(42)

puts "#{default_box.value} (#{typeof(default_box)})"
puts "#{inferred_box.value} (#{typeof(inferred_box)})"
puts "#{typed_box.value} (#{typeof(typed_box)})"
