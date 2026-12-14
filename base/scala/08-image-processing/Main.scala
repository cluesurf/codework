import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}
import java.util.Locale
import scala.collection.mutable.ArrayBuffer

object Main {
  private def clampInt(value: Int, lo: Int, hi: Int): Int = {
    if (value < lo) lo
    else if (value > hi) hi
    else value
  }

  private final case class P6Header(width: Int, height: Int, offset: Int)

  private def parseP6Header(raw: Array[Byte]): P6Header = {
    var index = 0
    val len = raw.length
    val tokens = ArrayBuffer.empty[String]
    while (tokens.length < 4 && index < len) {
      while (index < len && {
        val b = raw(index) & 0xFF
        b == 32 || b == 9 || b == 10 || b == 13
      }) {
        index += 1
      }
      if (index < len && (raw(index) & 0xFF) == 35) {
        while (index < len && (raw(index) & 0xFF) != 10) index += 1
      } else {
        val start = index
        while (index < len && {
          val b = raw(index) & 0xFF
          b != 32 && b != 9 && b != 10 && b != 13 && b != 35
        }) {
          index += 1
        }
        if (index > start) {
          tokens += new String(raw, start, index - start, StandardCharsets.US_ASCII)
        }
      }
    }
    if (tokens.length < 4 || tokens(0) != "P6" || tokens(3).toInt != 255) {
      throw new IllegalArgumentException("Expected binary P6 PPM with maxval 255")
    }
    P6Header(tokens(1).toInt, tokens(2).toInt, index + 1)
  }

  def main(args: Array[String]): Unit = {
    if (args.length < 4) {
      System.err.println("Usage: Main <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
      System.exit(1)
    }

    val inputPath = Path.of(args(0))
    val outputPath = Path.of(args(1))
    val outW = args(2).toInt
    val outH = args(3).toInt

    val raw = Files.readAllBytes(inputPath)
    val header = parseP6Header(raw)
    val inW = header.width
    val inH = header.height
    val offset = header.offset

    val inCount = inW * inH
    val gray = new Array[Double](inCount)
    var i = 0
    while (i < inCount) {
      val p = offset + i * 3
      val r = raw(p) & 0xFF
      val g = raw(p + 1) & 0xFF
      val b = raw(p + 2) & 0xFF
      gray(i) = 0.299 * r + 0.587 * g + 0.114 * b
      i += 1
    }

    val outCount = outW * outH
    val resized = new Array[Double](outCount)
    var dy = 0
    while (dy < outH) {
      val sy = if (outH > 1) dy.toDouble * (inH - 1) / (outH - 1) else 0.0
      val y0 = math.floor(sy).toInt
      val y1 = math.min(y0 + 1, inH - 1)
      val fy = sy - y0
      val oneMinusFy = 1.0 - fy
      val rowY0 = y0 * inW
      val rowY1 = y1 * inW
      val outRow = dy * outW
      var dx = 0
      while (dx < outW) {
        val sx = if (outW > 1) dx.toDouble * (inW - 1) / (outW - 1) else 0.0
        val x0 = math.floor(sx).toInt
        val x1 = math.min(x0 + 1, inW - 1)
        val fx = sx - x0
        val oneMinusFx = 1.0 - fx
        resized(outRow + dx) =
          oneMinusFx * oneMinusFy * gray(rowY0 + x0) +
          fx * oneMinusFy * gray(rowY0 + x1) +
          oneMinusFx * fy * gray(rowY1 + x0) +
          fx * fy * gray(rowY1 + x1)
        dx += 1
      }
      dy += 1
    }

    val weights = Array(1.0, 4.0, 6.0, 4.0, 1.0)
    val blurred = new Array[Double](outCount)
    var y = 0
    while (y < outH) {
      val outRow = y * outW
      var x = 0
      while (x < outW) {
        var acc = 0.0
        var ky = -2
        while (ky <= 2) {
          val sy = clampInt(y + ky, 0, outH - 1) * outW
          val wy = weights(ky + 2)
          var kx = -2
          while (kx <= 2) {
            val sx = clampInt(x + kx, 0, outW - 1)
            acc += resized(sy + sx) * wy * weights(kx + 2)
            kx += 1
          }
          ky += 1
        }
        blurred(outRow + x) = acc / 256.0
        x += 1
      }
      y += 1
    }

    val edges = new Array[Double](outCount)
    var minVal = Double.PositiveInfinity
    var maxVal = Double.NegativeInfinity
    y = 0
    while (y < outH) {
      val ym1 = clampInt(y - 1, 0, outH - 1) * outW
      val y0 = y * outW
      val yp1 = clampInt(y + 1, 0, outH - 1) * outW
      var x = 0
      while (x < outW) {
        val xm1 = clampInt(x - 1, 0, outW - 1)
        val xp1 = clampInt(x + 1, 0, outW - 1)
        val gx =
          -blurred(ym1 + xm1) + blurred(ym1 + xp1) -
          2.0 * blurred(y0 + xm1) + 2.0 * blurred(y0 + xp1) -
          blurred(yp1 + xm1) + blurred(yp1 + xp1)
        val gy =
          -blurred(ym1 + xm1) - 2.0 * blurred(ym1 + x) - blurred(ym1 + xp1) +
          blurred(yp1 + xm1) + 2.0 * blurred(yp1 + x) + blurred(yp1 + xp1)
        val mag = math.hypot(gx, gy)
        edges(y0 + x) = mag
        if (mag < minVal) minVal = mag
        if (mag > maxVal) maxVal = mag
        x += 1
      }
      y += 1
    }

    val headerBytes = s"P5\n$outW $outH\n255\n".getBytes(StandardCharsets.US_ASCII)
    val outBytes = new Array[Byte](headerBytes.length + outCount)
    System.arraycopy(headerBytes, 0, outBytes, 0, headerBytes.length)

    val span = maxVal - minVal
    var minByte = 255
    var maxByte = 0
    var pixelSum = 0L

    i = 0
    while (i < outCount) {
      val value =
        if (span < 1e-12) 0
        else clampInt(math.floor((edges(i) - minVal) * 255.0 / span + 0.5).toInt, 0, 255)
      outBytes(headerBytes.length + i) = value.toByte
      if (value < minByte) minByte = value
      if (value > maxByte) maxByte = value
      pixelSum += value.toLong
      i += 1
    }

    Files.write(outputPath, outBytes)

    val mean = pixelSum.toDouble / outCount.toDouble
    val meanStr = String.format(Locale.US, "%.4f", Double.box(mean))
    println(s"dimensions ${outW}x$outH min $minByte max $maxByte mean $meanStr sum $pixelSum")
  }
}
