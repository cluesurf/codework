OPTION CASEMAP:NONE

SHOW_EXPR MACRO label_id, expr
    expr_txt_&label_id BYTE "&expr = ", 0
    expr_val_&label_id DWORD expr
ENDM

.const
SHOW_EXPR sum_demo,  <2 + 3>    ; text "2 + 3 = ", value 5
SHOW_EXPR prod_demo, <4 * 5>    ; text "4 * 5 = ", value 20

.code
getSumExpr PROC
    lea rax, expr_txt_sum_demo
    mov edx, expr_val_sum_demo
    ret
getSumExpr ENDP
END
