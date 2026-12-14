--!strict
local Code = {}

function Code.sievePrimes(limit: number): (number, number, number)
	if limit < 2 then
		return 0, 0, 0
	end

	local composite = buffer.create(limit + 1)
	buffer.writeu8(composite, 0, 1)
	buffer.writeu8(composite, 1, 1)

	local factor = 2
	while factor * factor <= limit do
		if buffer.readu8(composite, factor) == 0 then
			local multiple = factor * factor
			while multiple <= limit do
				buffer.writeu8(composite, multiple, 1)
				multiple += factor
			end
		end
		factor += 1
	end

	local count = 0
	local lastPrime = 0
	local total = 0
	for candidate = 2, limit do
		if buffer.readu8(composite, candidate) == 0 then
			count += 1
			lastPrime = candidate
			total += candidate
		end
	end

	return count, lastPrime, total
end

return Code
