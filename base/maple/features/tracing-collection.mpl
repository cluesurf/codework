# Maple's tracing garbage collector preserves reachable chains while clearing weak orphan cycles.
MakeOrphanCycle := proc(weak_refs::table)
    local orphan_a, orphan_b;
    orphan_a := table(['value' = "a"]);
    orphan_b := table(['value' = "b", 'peer' = orphan_a]);
    orphan_a['peer'] := orphan_b;
    weak_refs['a'] := orphan_a;
    weak_refs['b'] := orphan_b;
    return NULL;
end proc:

tail := table(['value' = "tail", 'next' = NULL]):
middle := table(['value' = "middle", 'next' = tail]):
head := table(['value' = "head", 'next' = middle]):

weak_refs := table(weak):
MakeOrphanCycle(weak_refs):
gc():

print(head['next']['next']['value']);                         # "tail"
print([assigned(weak_refs['a']), assigned(weak_refs['b'])]);  # [false, false]
