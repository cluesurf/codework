/ Without a tracing GC or raw pointers, K achieves memory safety through
/ deterministic reference counting and copy-on-write value semantics.
values:2 4 6
borrowedSlice:values       / shares backing vector immutably
sliceSum:+/borrowedSlice   / 12
values,:8                  / copy-on-write detaches values safely; borrowedSlice stays valid

(sliceSum; #values; borrowedSlice)   / (12; 4; 2 4 6)
