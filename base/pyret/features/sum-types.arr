data Shape:
  | circle(radius :: Number)
  | rectangle(width :: Number, height :: Number)
end

fun area(s :: Shape) -> Number:
  cases (Shape) s:
    | circle(r) => 3.141592653589793 * (r * r)
    | rectangle(w, h) => w * h
  end
where:
  area(circle(2.0)) is%(num-within(0.0001)) 12.56637
  area(rectangle(3.0, 4.0)) is 12.0
end
