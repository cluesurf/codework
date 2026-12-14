nums:10 20 30

/ Built-in indexing never reads arbitrary memory: out-of-bounds yields null (0N).
safeValid:nums@2         / 30
safeMissing:nums@5       / 0N

readAt:{[items;index]
  $[(index<0)|index>=#items; '"index out of bounds"; items@index]}

checked:readAt[nums;2]   / 30
trapped:@[readAt[nums;]; 5; {"bounds error: ",x}]
(safeValid;safeMissing;checked;trapped)
