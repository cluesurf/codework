List<Integer> dynamicSequence() {
    def slot = 10
    int numericResult = slot + 5
    slot = 'ten'
    int stringLength = slot.length()
    return [numericResult, stringLength]
}

assert dynamicSequence() == [15, 3]
println dynamicSequence()
