OPTION CASEMAP:NONE

FloatPair STRUCT
    x REAL8 ?
    y REAL8 ?
FloatPair ENDS

Point2D TYPEDEF FloatPair

.data
sample FloatPair <3.0, 4.0>

.code
; Accepts a FloatPair interchangeably through transparent alias Point2D.
manhattan PROC
    movsd xmm0, (Point2D PTR [rcx]).x
    addsd xmm0, (Point2D PTR [rcx]).y
    ret                         ; returns 7.0 for (3.0, 4.0)
manhattan ENDP
END
