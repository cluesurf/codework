# Ratfor and Fortran pass arguments by reference
subroutine swapValues(left, right)
integer left, right, temp
temp = left
left = right
right = temp
return
end

program demo
integer alpha, beta
alpha = 10
beta = 25
call swapValues(alpha, beta)
write(*, *) alpha, beta
end
