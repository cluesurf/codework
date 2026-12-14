// Values carry runtime type tags inspected with std.type / std.isNumber.
local inspectSlot(slot) =
  if std.isNumber(slot) then slot + 5
  else if std.isString(slot) then std.length(slot)
  else error ('unexpected type: ' + std.type(slot));

{
  dynamicSequence: [inspectSlot(10), inspectSlot('ten')],   // [15, 3]
  types: [std.type(10), std.type('ten')],                   // ["number", "string"]
}
