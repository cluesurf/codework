local address = |||-
  Line 1
  Line 2
|||;

local lines = std.split(address, '\n');

{
  address: address,
  lineCount: std.length(lines),   // 2
}
