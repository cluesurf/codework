# KCL executes inside a managed runtime that reclaims unreachable allocations.
buildReachableChain = lambda {
    _orphanEntry = { label = "orphan", values = [1, 2, 3] }
    {
        value = "head"
        next = {
            value = "middle"
            next = {
                value = "tail"
                next = None
            }
        }
    }
}

head = buildReachableChain()
assert head.next.next.value == "tail"
