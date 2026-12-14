local first = 'Ada';
local last = 'Lovelace';
local fullName = first + ' ' + last;

local concat(left, right) = left + right;

{
  fullName: fullName,               // "Ada Lovelace"
  version: concat('v', '2'),        // "v2"
}
