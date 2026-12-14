// `tailstrict` forces arguments eagerly and executes the recursive call
// in constant stack space.
local sumTo(limit, accumulator=0) =
  if limit <= 0 then accumulator
  else sumTo(limit - 1, accumulator + limit) tailstrict;

{
  sumTo:: sumTo,
  total: sumTo(100000, 0),   // 5000050000
}
