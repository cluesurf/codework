--!strict
export type WordEntry = {
	word: string,
	count: number,
}

local Code = {}

function Code.countWords(text: string, topCount: number): ({ WordEntry }, number, number)
	local counts: { [string]: number } = {}
	local totalWords = 0

	for token in string.gmatch(text, "[A-Za-z]+") do
		local word = string.lower(token)
		counts[word] = (counts[word] or 0) + 1
		totalWords += 1
	end

	local entries: { WordEntry } = {}
	for word, count in counts do
		table.insert(entries, { word = word, count = count })
	end

	table.sort(entries, function(left: WordEntry, right: WordEntry): boolean
		if left.count ~= right.count then
			return left.count > right.count
		end
		return left.word < right.word
	end)

	local uniqueWords = #entries
	local limit = math.min(topCount, uniqueWords)
	local topEntries: { WordEntry } = {}
	for index = 1, limit do
		table.insert(topEntries, entries[index])
	end

	return topEntries, totalWords, uniqueWords
end

return Code
