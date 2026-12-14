// Adding `tailstrict` to a call forces every argument eagerly before entry,
// avoiding thunk accumulation and immediately surfacing errors in strict slots.
local strictSum(accumulator, items) =
  if std.length(items) == 0 then accumulator
  else strictSum(accumulator + items[0], items[1:]) tailstrict;

{
  strictSum:: strictSum,
  total: strictSum(0, [1, 2, 3, 4, 5]) tailstrict,   // 15
  // Calling `strictSum(error 'boom', []) tailstrict` immediately raises 'boom'.
}
