fun sum-values(items :: List<Number>) -> Number:
  for fold(acc from 0, n from items):
    acc + n
  end
end

values = [list: 10, 20, 30]
total = sum-values(values)
extended = link(40, values)

check:
  total is 60
  extended.length() is 4
end
