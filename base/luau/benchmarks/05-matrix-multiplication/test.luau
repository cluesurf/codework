--!strict
local Code = require("./code")
local summary = Code.multiplyMatrices(2, { 1, 2, 3, 4 }, { 5, 6, 7, 8 })
print(string.format("size %d", summary.size))
print(string.format("trace %.6f", summary.trace))
print(string.format("sum %.6f", summary.total))
print(string.format("corners %.6f %.6f %.6f", summary.firstCorner, summary.middleCorner, summary.lastCorner))
