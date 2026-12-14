local buf = blob();
buf.writen(127, 'c');
local sizeInt8 = buf.len();
buf.writen(65535, 'w');
local sizeUInt16 = buf.len() - sizeInt8;
local counter = 1000000000000;
local sizeInt = _intsize_;
print("i8=" + sizeInt8 + " u16=" + sizeUInt16 + " int=" + sizeInt + " c=" + counter + "\n");
