.section .text
.globl write_network_port
write_network_port:
    movw $0x1F90, %ax           # host port 8080
    rolw $8, %ax                # convert to big-endian [0x1F, 0x90]
    movw %ax, (%rdi)            # store into NetworkHeader.port
    movzbl (%rdi), %eax         # byte0 = 0x1F
    movzbl 1(%rdi), %edx        # byte1 = 0x90
    ret
