type Point2D = {Number; Number}

fun manhattan(p :: Point2D) -> Number:
  num-abs(p.{0}) + num-abs(p.{1})
where:
  manhattan({3.0; 4.0}) is 7.0
end
