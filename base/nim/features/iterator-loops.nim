proc totalChars(words: openArray[string]): int =
  for word in words:
    result += word.len

echo totalChars(["ant", "bear", "cat"])
echo totalChars(newSeq[string]())
