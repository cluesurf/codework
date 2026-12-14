nextflow.enable.dsl = 2

workflow {
    final temp = 22
    final tier = (temp >= 30) ? "hot" : (temp >= 15) ? "mild" : "cold"
    println tier
}
