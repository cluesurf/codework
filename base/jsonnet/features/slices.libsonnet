local items = [10, 20, 30, 40, 50];
local middle = items[1:4];

local sum(values) =
  std.foldl(function(total, value) total + value, values, 0);

{
  middle: middle,        // [20, 30, 40]
  total: sum(middle),    // 90
}
