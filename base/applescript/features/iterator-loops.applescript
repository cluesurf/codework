set wordsList to {"ant", "bear", "cat"}
set totalLength to 0
repeat with wordItem in wordsList
    set totalLength to totalLength + (length of wordItem)
end repeat
return totalLength
