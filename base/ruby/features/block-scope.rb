def block_scope_demo
  total = 10
  inner_total = nil

  1.times do |; total|
    total = 25
    inner_total = total
  end

  [inner_total, total]
end

p block_scope_demo
