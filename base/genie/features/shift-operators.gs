[indent=4]

init
    left : int32 = 3 << 2
    arith_right : int32 = -16 >> 2
    logical_right : uint32 = ((uint32) (-16)) >> 2
    print ("%d %d %u", left, arith_right, logical_right)
