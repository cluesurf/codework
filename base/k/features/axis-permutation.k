/ Monadic `+` (flip) swaps the leading two axes of any matrix or tensor.
cube:(2;3;2)#1+!12
permuted:+cube              / shape (3; 2; 2): out[j;i;k] = cube[i;j;k]
shape:{[arr] (#arr; #*arr; #**arr)}

matrix2d:+(1 2 3; 4 5 6)    / (1 4; 2 5; 3 6)
(shape permuted; matrix2d)
