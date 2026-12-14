local expr = "6 * 7";
local compiled = compilestring("return " + expr);
local result = compiled();
print(result + "\n");
