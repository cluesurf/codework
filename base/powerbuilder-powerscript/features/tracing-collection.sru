global type n_node from nonvisualobject
end type
type variables
string is_label
n_node inv_next
end variables

// Reachable chain survives while unreachable orphan cycle is reclaimed
n_node lnv_head, lnv_mid, lnv_tail, lnv_orphan_a, lnv_orphan_b
lnv_head = CREATE n_node
lnv_mid = CREATE n_node
lnv_tail = CREATE n_node
lnv_head.inv_next = lnv_mid
lnv_mid.inv_next = lnv_tail
lnv_orphan_a = CREATE n_node
lnv_orphan_b = CREATE n_node
lnv_orphan_a.inv_next = lnv_orphan_b
lnv_orphan_b.inv_next = lnv_orphan_a
SetNull(lnv_orphan_a)
SetNull(lnv_orphan_b)
GarbageCollect()
