--!strict
export type MatrixSummary = {
	size: number,
	trace: number,
	total: number,
	firstCorner: number,
	middleCorner: number,
	lastCorner: number,
}

local Code = {}

function Code.multiplyMatrices(size: number, left: { number }, right: { number }): MatrixSummary
	local cells = size * size
	local product: { number } = table.create(cells, 0)

	for row = 0, size - 1 do
		local rowOffset = row * size
		for inner = 0, size - 1 do
			local leftValue = left[rowOffset + inner + 1]
			local innerOffset = inner * size
			for column = 0, size - 1 do
				local index = rowOffset + column + 1
				product[index] += leftValue * right[innerOffset + column + 1]
			end
		end
	end

	local trace = 0
	local total = 0
	for index = 0, size - 1 do
		trace += product[index * size + index + 1]
	end
	for index = 1, cells do
		total += product[index]
	end

	local middle = math.floor(size / 2)
	return {
		size = size,
		trace = trace,
		total = total,
		firstCorner = product[1],
		middleCorner = product[middle * size + middle + 1],
		lastCorner = product[cells],
	}
end

return Code
