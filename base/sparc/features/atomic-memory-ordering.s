! Release-acquire synchronization using SPARC V9 membar instructions
.global publish_payload
publish_payload:
    mov 42, %o2
    st %o2, [%o0]
    membar #LoadStore | #StoreStore
    mov 1, %o3
    retl
    st %o3, [%o1]

.global consume_payload
consume_payload:
1:
    ld [%o1], %o2
    cmp %o2, 0
    be 1b
    nop
    membar #LoadLoad | #LoadStore
    retl
    ld [%o0], %o0
