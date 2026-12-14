import java.util.Locale
import kotlin.math.abs

data class MatrixSummary(
    val size: Int,
    val trace: Double,
    val sum: Double,
    val first: Double,
    val middle: Double,
    val last: Double,
)

fun formatDouble(v: Double): String {
    val normalized = if (abs(v) < 1e-12) 0.0 else v
    return String.format(Locale.US, "%.6f", normalized)
}

fun multiplyMatrices(n: Int, a: DoubleArray, b: DoubleArray): DoubleArray {
    val count = n * n
    val c = DoubleArray(count)
    for (i in 0 until n) {
        val iRow = i * n
        for (k in 0 until n) {
            val aik = a[iRow + k]
            val kRow = k * n
            for (j in 0 until n) {
                c[iRow + j] += aik * b[kRow + j]
            }
        }
    }
    return c
}

fun summarizeMatrix(n: Int, c: DoubleArray): MatrixSummary {
    val count = n * n
    var trace = 0.0
    for (i in 0 until n) {
        trace += c[i * n + i]
    }
    var sum = 0.0
    for (i in 0 until count) {
        sum += c[i]
    }
    val mid = n / 2
    return MatrixSummary(n, trace, sum, c[0], c[mid * n + mid], c[count - 1])
}
