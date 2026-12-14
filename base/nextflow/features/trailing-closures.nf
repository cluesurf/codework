nextflow.enable.dsl = 2

def repeatTimes(count, action) {
    for (int i = 0; i < count; i++) {
        action(i)
    }
}

workflow {
    def steps = []
    repeatTimes(3) { i ->
        steps << i
    }
    println steps
}
