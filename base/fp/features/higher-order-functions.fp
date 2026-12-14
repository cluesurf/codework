# Functional forms combine unary functions without naming arguments
Def addThree = + o [id, ~3]
Def applyTwiceAddThree = addThree o addThree

applyTwiceAddThree : 4
