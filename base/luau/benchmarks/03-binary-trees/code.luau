--!strict
export type TreeNode = {
	left: TreeNode?,
	right: TreeNode?,
}

local Code = {}

function Code.makeTree(depth: number): TreeNode
	if depth <= 0 then
		return { left = nil, right = nil }
	end
	return {
		left = Code.makeTree(depth - 1),
		right = Code.makeTree(depth - 1),
	}
end

function Code.checkTree(node: TreeNode): number
	if node.left ~= nil and node.right ~= nil then
		return 1 + Code.checkTree(node.left) + Code.checkTree(node.right)
	end
	return 1
end

function Code.runBinaryTrees(requestedMaxDepth: number): { string }
	local minimumDepth = 4
	local effectiveMax = math.max(minimumDepth + 2, requestedMaxDepth)
	local stretchDepth = effectiveMax + 1
	local lines: { string } = {}

	table.insert(
		lines,
		string.format("stretch tree of depth %d\t check: %d", stretchDepth, Code.checkTree(Code.makeTree(stretchDepth)))
	)

	local longLived = Code.makeTree(effectiveMax)

	for depth = minimumDepth, effectiveMax, 2 do
		local iterations = bit32.lshift(1, effectiveMax - depth + minimumDepth)
		local total = 0
		for _ = 1, iterations do
			total += Code.checkTree(Code.makeTree(depth))
		end
		table.insert(lines, string.format("%d\t trees of depth %d\t check: %d", iterations, depth, total))
	end

	table.insert(
		lines,
		string.format("long lived tree of depth %d\t check: %d", effectiveMax, Code.checkTree(longLived))
	)
	return lines
end

return Code
