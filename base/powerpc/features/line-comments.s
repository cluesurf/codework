# Double the 64-bit integer argument in register r3
.globl double_value
double_value:
    add 3, 3, 3      # Multiply n by 2 into return register r3
    blr              # Return to caller via link register
