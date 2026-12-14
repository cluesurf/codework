data Shape:
  | circle(r :: Number)
  | rect(w :: Number, h :: Number)
end

fun area(shape :: Shape) -> Number:
  cases (Shape) shape:
    | circle(r) => 3.141592653589793 * (r * r)
    | rect(w, h) => w * h
  end
where:
  area(rect(3, 4)) is 12
end
