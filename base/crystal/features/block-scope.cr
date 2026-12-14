def block_scope_demo : {Int32, Int32}
  total = 10
  inner_block = ->(total : Int32) do
    scoped = total
    scoped
  end
  inner_total = inner_block.call(25)
  {inner_total, total}
end

puts block_scope_demo.inspect
