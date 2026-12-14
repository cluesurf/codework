fun shadow-demo() -> {Number; Number}:
  total = 10
  inner-total = block:
    shadow total = 25
    total
  end
  {inner-total; total}
where:
  shadow-demo() is {25; 10}
end
