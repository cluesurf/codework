def split(items)
  head, *tail = items
  [head, tail]
end

p split([10, 20, 30, 40])
p split([7])
