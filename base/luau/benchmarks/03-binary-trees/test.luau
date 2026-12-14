--!strict
local Code = require("./code")
local maximumDepth = tonumber((...)) or 14
for _, line in Code.runBinaryTrees(maximumDepth) do
	print(line)
end
