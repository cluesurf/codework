; Emit exact uncoalesced stores and loads to hardware status register
.equ STATUS_REG, 0x00C0
.text
.global touch_status
touch_status:
    ldi r16, 0x01
    sts STATUS_REG, r16 ; first store preserved
    ldi r16, 0x02
    sts STATUS_REG, r16 ; second store preserved
    lds r24, STATUS_REG ; first read preserved
    lds r22, STATUS_REG ; second read preserved
    ret
