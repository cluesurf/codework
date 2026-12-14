<?lasso
local(base = 10)
local(addBase = { return #1 + #base })

define runCaller(fn)::integer => {
  local(base = 100)
  return #fn(5)
}

stdoutnl(runCaller(#addBase))
?>
