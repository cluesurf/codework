--!strict
local Code = require("./code")
local sampleText = "Alpha beta alpha gamma, Beta! alpha delta123gamma"
local entries, totalWords, uniqueWords = Code.countWords(sampleText, 10)
for _, entry in entries do
	print(string.format("%s %d", entry.word, entry.count))
end
print(string.format("total %d unique %d", totalWords, uniqueWords))
