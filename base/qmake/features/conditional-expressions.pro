temp = 22

defineReplace(classifyTemp) {
    t = $$1
    !lessThan(t, 30): return("hot")
    !lessThan(t, 15): return("mild")
    return("cold")
}

tier = $$classifyTemp($$temp)
message("tier = $$tier")
