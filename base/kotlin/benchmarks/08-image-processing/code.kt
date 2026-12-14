import java.nio.charset.StandardCharsets
import java.util.concurrent.Callable
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import kotlin.math.floor
import kotlin.math.sqrt

data class ImageOutput(
    val pgmBytes: ByteArray,
    val minByte: Int,
    val maxByte: Int,
    val mean: Double,
    val pixelSum: Long,
)

private fun runRowStripes(
    executor: ExecutorService?,
    workerCount: Int,
    rowCount: Int,
    task: (Int, Int) -> Unit,
) {
    if (executor == null || workerCount <= 1 || rowCount <= 1) {
        task(0, rowCount)
        return
    }
    val stripes = minOf(workerCount, rowCount)
    val callables = List(stripes) { w ->
        val start = ((w.toLong() * rowCount) / stripes).toInt()
        val end = (((w + 1).toLong() * rowCount) / stripes).toInt()
        Callable {
            task(start, end)
        }
    }
    for (future in executor.invokeAll(callables)) {
        future.get()
    }
}

private fun clampInt(value: Int, lo: Int, hi: Int): Int {
    return when {
        value < lo -> lo
        value > hi -> hi
        else -> value
    }
}

private data class P6Header(val width: Int, val height: Int, val offset: Int)

private fun parseP6Header(raw: ByteArray): P6Header {
    var index = 0
    val len = raw.size
    val tokens = ArrayList<String>(4)
    while (tokens.size < 4 && index < len) {
        while (index < len) {
            val b = raw[index].toInt() and 0xFF
            if (b != 32 && b != 9 && b != 10 && b != 13) break
            index++
        }
        if (index < len && (raw[index].toInt() and 0xFF) == 35) {
            while (index < len && (raw[index].toInt() and 0xFF) != 10) index++
            continue
        }
        val start = index
        while (index < len) {
            val b = raw[index].toInt() and 0xFF
            if (b == 32 || b == 9 || b == 10 || b == 13 || b == 35) break
            index++
        }
        if (index > start) {
            tokens.add(String(raw, start, index - start, StandardCharsets.US_ASCII))
        }
    }
    if (tokens.size < 4 || tokens[0] != "P6" || tokens[3].toInt() != 255) {
        throw IllegalArgumentException("Expected binary P6 PPM with maxval 255")
    }
    return P6Header(tokens[1].toInt(), tokens[2].toInt(), index + 1)
}

fun processImage(raw: ByteArray, outW: Int, outH: Int, workers: Int = 1): ImageOutput {
    val header = parseP6Header(raw)
    val inW = header.width
    val inH = header.height
    val offset = header.offset

    val gray = DoubleArray(inW * inH)
    for (i in 0 until inW * inH) {
        val p = offset + i * 3
        val r = raw[p].toInt() and 0xFF
        val g = raw[p + 1].toInt() and 0xFF
        val b = raw[p + 2].toInt() and 0xFF
        gray[i] = 0.299 * r + 0.587 * g + 0.114 * b
    }

    val workerCount = maxOf(1, workers)
    val outCount = outW * outH
    val resized = DoubleArray(outCount)
    val weights = doubleArrayOf(1.0, 4.0, 6.0, 4.0, 1.0)
    val blurred = DoubleArray(outCount)
    val edges = DoubleArray(outCount)

    val executor = if (workerCount > 1) Executors.newFixedThreadPool(workerCount) else null
    try {
        runRowStripes(executor, workerCount, outH) { startY, endY ->
            for (dy in startY until endY) {
                val sy = if (outH > 1) dy.toDouble() * (inH - 1) / (outH - 1) else 0.0
                val y0 = floor(sy).toInt()
                val y1 = minOf(y0 + 1, inH - 1)
                val fy = sy - y0
                val oneMinusFy = 1.0 - fy
                val rowY0 = y0 * inW
                val rowY1 = y1 * inW
                val outRow = dy * outW
                for (dx in 0 until outW) {
                    val sx = if (outW > 1) dx.toDouble() * (inW - 1) / (outW - 1) else 0.0
                    val x0 = floor(sx).toInt()
                    val x1 = minOf(x0 + 1, inW - 1)
                    val fx = sx - x0
                    val oneMinusFx = 1.0 - fx
                    resized[outRow + dx] =
                        oneMinusFx * oneMinusFy * gray[rowY0 + x0] +
                        fx * oneMinusFy * gray[rowY0 + x1] +
                        oneMinusFx * fy * gray[rowY1 + x0] +
                        fx * fy * gray[rowY1 + x1]
                }
            }
        }

        runRowStripes(executor, workerCount, outH) { startY, endY ->
            for (y in startY until endY) {
                val outRow = y * outW
                for (x in 0 until outW) {
                    var acc = 0.0
                    for (ky in -2..2) {
                        val sy = clampInt(y + ky, 0, outH - 1) * outW
                        val wy = weights[ky + 2]
                        for (kx in -2..2) {
                            val sx = clampInt(x + kx, 0, outW - 1)
                            acc += resized[sy + sx] * wy * weights[kx + 2]
                        }
                    }
                    blurred[outRow + x] = acc / 256.0
                }
            }
        }

        runRowStripes(executor, workerCount, outH) { startY, endY ->
            for (y in startY until endY) {
                val ym1 = clampInt(y - 1, 0, outH - 1) * outW
                val y0 = y * outW
                val yp1 = clampInt(y + 1, 0, outH - 1) * outW
                for (x in 0 until outW) {
                    val xm1 = clampInt(x - 1, 0, outW - 1)
                    val xp1 = clampInt(x + 1, 0, outW - 1)
                    val gx =
                        -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
                        2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
                        blurred[yp1 + xm1] + blurred[yp1 + xp1]
                    val gy =
                        -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
                        blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1]
                    edges[y0 + x] = sqrt(gx * gx + gy * gy)
                }
            }
        }
    } finally {
        executor?.shutdown()
    }

    var minVal = Double.POSITIVE_INFINITY
    var maxVal = Double.NEGATIVE_INFINITY
    for (i in 0 until outCount) {
        val mag = edges[i]
        if (mag < minVal) minVal = mag
        if (mag > maxVal) maxVal = mag
    }

    val headerBytes = "P5\n$outW $outH\n255\n".toByteArray(StandardCharsets.US_ASCII)
    val outBytes = ByteArray(headerBytes.size + outCount)
    System.arraycopy(headerBytes, 0, outBytes, 0, headerBytes.size)

    val span = maxVal - minVal
    var minByte = 255
    var maxByte = 0
    var pixelSum = 0L

    for (i in 0 until outCount) {
        val value = if (span < 1e-12) {
            0
        } else {
            clampInt(floor((edges[i] - minVal) * 255.0 / span + 0.5).toInt(), 0, 255)
        }
        outBytes[headerBytes.size + i] = value.toByte()
        if (value < minByte) minByte = value
        if (value > maxByte) maxByte = value
        pixelSum += value.toLong()
    }

    val mean = pixelSum.toDouble() / outCount.toDouble()
    return ImageOutput(outBytes, minByte, maxByte, mean, pixelSum)
}
