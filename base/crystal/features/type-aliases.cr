alias Point2D = {Float64, Float64}

def manhattan(p : Point2D) : Float64
  p[0].abs + p[1].abs
end

puts manhattan({3.0, 4.0})
