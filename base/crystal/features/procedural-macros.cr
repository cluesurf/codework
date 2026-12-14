macro make_getters(*fields)
  {% for field in fields %}
    @{{field.var.id}} : {{field.type}}

    def get_{{field.var.id}} : {{field.type}}
      @{{field.var.id}}
    end
  {% end %}
end

struct Point
  make_getters x : Int32, y : Int32

  def initialize(@x : Int32, @y : Int32)
  end
end

point = Point.new(3, 8)
puts point.get_x
puts point.get_y
