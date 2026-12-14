nextflow.enable.dsl = 2

def updateScore() {
    def score = 10
    score = score + 15
    score = 40
    return score
}

workflow {
    println updateScore()
}
