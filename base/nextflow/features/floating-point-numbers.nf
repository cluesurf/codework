nextflow.enable.dsl = 2

double circleArea(double radius) {
    return 3.141592653589793d * radius * radius
}

workflow {
    double inf = 1.0d / 0.0d
    double nan = 0.0d / 0.0d
    println circleArea(2.5d)
    println [inf.isInfinite(), nan != nan]
}
