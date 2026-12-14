struct User
  getter id : Int32
  getter name : String

  def initialize(@id : Int32, @name : String)
  end
end

def field_names(type : T.class) : Array(String) forall T
  {% begin %}
    [
      {% for ivar in T.instance_vars %}
        {{ ivar.name.stringify }},
      {% end %}
    ] of String
  {% end %}
end

def field_count(type : T.class) : Int32 forall T
  {% begin %}
    {{ T.instance_vars.size }}
  {% end %}
end

puts field_names(User).inspect
puts field_count(User)
