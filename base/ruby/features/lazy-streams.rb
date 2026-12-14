def first_even_naturals(count)
  naturals = (1..Float::INFINITY).lazy
  naturals.select(&:even?).first(count)
end

p first_even_naturals(4)
