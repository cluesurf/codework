WITH ["ant", "bear", "cat"] AS words
UNWIND words AS word
RETURN sum(size(word)) AS totalLength;
