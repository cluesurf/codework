|| Type synonyms declared with == are completely interchangeable with their target
point2d == (num, num)

manhattan :: point2d -> num
manhattan (x, y) = abs x + abs y

distance :: num
distance = manhattan (3.0, 4.0)
