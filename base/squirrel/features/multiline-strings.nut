local address = @"Line 1
Line 2";
local hasBreak = address.find("\n") != null;
print(address + " (break=" + hasBreak + ")\n");
