# Transpose outer axes of a 2x3x2 nested sequence to shape 3x2x2
Def permute102 = trans
Def cube = ~<<<1, 2>, <3, 4>, <5, 6>>, <<7, 8>, <9, 10>, <11, 12>>>

permute102 : (cube : <>)
