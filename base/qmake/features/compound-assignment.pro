callCounter = 0
counts_0 = 10
counts_1 = 20

defineReplace(getIndex) {
    callCounter = $$num_add($$callCounter, 1)
    export(callCounter)
    return(1)
}

defineTest(bumpSlot) {
    idx = $$getIndex()
    target = counts_$${idx}
    eval($${target} += 5)
    export($$target)
    return(true)
}

bumpSlot()
message("values=$$counts_1 calls=$$callCounter")
