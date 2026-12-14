nextflow.enable.dsl = 2

def parsePositive(text) {
    def value = Integer.parseInt(text)
    if (value <= 0) {
        throw new IllegalArgumentException("Expected positive integer: ${text}")
    }
    return value
}

def safeParse(text) {
    try {
        return parsePositive(text)
    } catch (IllegalArgumentException err) {
        return 0
    }
}

workflow {
    println [safeParse("-4"), safeParse("12")]
}
