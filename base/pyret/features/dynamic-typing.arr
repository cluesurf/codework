fun dynamic-slot() -> {Number; Number} block:
  var slot = 10
  sum = slot + 5
  slot := "ten"
  len = string-length(slot)
  {sum; len}
where:
  dynamic-slot() is {15; 3}
end
