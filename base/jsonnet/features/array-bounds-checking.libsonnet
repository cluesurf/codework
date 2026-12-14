local nums = [10, 20, 30];

local readAt(items, index) = items[index];

local safeReadAt(items, index) =
  if index >= 0 && index < std.length(items) then items[index]
  else null;

{
  validElement: readAt(nums, 2),       // 30
  outOfBounds: safeReadAt(nums, 5),    // null (readAt(nums, 5) aborts with bounds error)
}
