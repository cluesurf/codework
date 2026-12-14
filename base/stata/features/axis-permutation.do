mata:
// Represent 2x3x2 tensor as 2 matrices of shape 3x2, permute [1,0,2] -> 3 matrices of shape 2x2
cube = J(2, 1, NULL)
cube[1] = &(1, 2 \ 3, 4 \ 5, 6)
cube[2] = &(7, 8 \ 9, 10 \ 11, 12)

out = J(3, 1, NULL)
for (j = 1; j <= 3; j++) {
    out[j] = &((*cube[1])[j, .] \ (*cube[2])[j, .])
}
*out[1]
*out[2]
*out[3]
end
