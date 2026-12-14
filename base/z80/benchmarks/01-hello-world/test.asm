    EXTERN hello_message

    SECTION code_user
_start:
    LD SP, $FFFE
    CALL hello_message

    LD A, B
    OR A
    JR NZ, .fail
    LD A, C
    CP 14
    JR NZ, .fail

    LD DE, output_buffer
    LDIR

    LD A, (output_buffer)
    CP 'H'
    JR NZ, .fail
    LD A, (output_buffer + 13)
    CP 10
    JR NZ, .fail

    LD HL, 0
    HALT

.fail:
    LD HL, 1
    HALT

    SECTION bss_user
output_buffer:
    DEFS 16
