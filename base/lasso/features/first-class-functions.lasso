<?lasso
local(addOne = { return #1 + 1 })
local(square = { return #1 * #1 })
local(ops = array(#addOne, #square))

local(current = 3)
with fn in #ops do => {
  #current = #fn(#current)
}
stdoutnl(#current)
?>
