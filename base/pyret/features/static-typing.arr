fun line-total(unit-price :: Number, quantity :: Number) -> Number:
  unit-price * quantity
where:
  line-total(15, 3) is 45
  line-total("15", 3) raises "Number"
end
