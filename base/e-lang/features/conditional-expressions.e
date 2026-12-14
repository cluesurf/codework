def classifyTemp(temp :int) :String {
    def tier := if (temp >= 30) {
        "hot"
    } else if (temp >= 15) {
        "mild"
    } else {
        "cold"
    }
    return tier
}

println([classifyTemp(34), classifyTemp(20), classifyTemp(5)])
