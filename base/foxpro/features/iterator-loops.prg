LOCAL words, word, totalLen
words = CREATEOBJECT("Collection")
words.Add("ant")
words.Add("bear")
words.Add("cat")

totalLen = 0
FOR EACH word IN words
  totalLen = totalLen + LEN(word)
ENDFOR
? totalLen  && 10
