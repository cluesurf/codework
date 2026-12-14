def circle_area(radius : Float64) : Float64
  3.141592653589793 * radius * radius
end

inf = 1.0 / 0.0
nan = 0.0 / 0.0

puts circle_area(2.5)
puts inf
puts nan.nan?
puts nan != nan
