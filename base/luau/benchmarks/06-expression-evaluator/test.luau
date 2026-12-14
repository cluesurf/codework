--!strict
local Code = require("./code")
local samples = {
	"(let x 10 (+ x (call clamp 15 0 12)))",
	"(/ 1 0)",
	"(+ x 1)",
}
for _, line in samples do
	local value, err = Code.evaluateLine(line)
	if err == nil and value ~= nil then
		local formatted = string.format("%.6f", if value == 0 then 0 else value)
		print("ok " .. (if formatted == "-0.000000" then "0.000000" else formatted))
	else
		print("error " .. tostring(err))
	end
end
