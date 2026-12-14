<?lasso
define makeAdder(step::integer) => {
  return { return #1 + #step }
}

local(addFive = makeAdder(5))
stdoutnl(#addFive(7))
?>
