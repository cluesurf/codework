import groovy.transform.CompileStatic
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths

@CompileStatic
int clampInt(int value, int lo, int hi) {
    if (value < lo) return lo
    if (value > hi) return hi
    return value
}

@CompileStatic
int[] parseP6Header(byte[] raw) {
    int i = 0
    int len = raw.length
    List<String> tokens = new ArrayList<>(4)

    while (tokens.size() < 4 && i < len) {
        while (i < len) {
            int b = raw[i] & 0xFF
            if (b == 32 || b == 9 || b == 10 || b == 13) {
                i++
            } else {
                break
            }
        }
        if (i < len && (raw[i] & 0xFF) == 35) {
            while (i < len && (raw[i] & 0xFF) != 10) {
                i++
            }
            continue
        }
        int start = i
        while (i < len) {
            int b = raw[i] & 0xFF
            if (b == 32 || b == 9 || b == 10 || b == 13 || b == 35) {
                break
            }
            i++
        }
        if (i > start) {
            tokens.add(new String(raw, start, i - start, StandardCharsets.US_ASCII))
        }
    }

    if (tokens.size() < 4 || tokens.get(0) != "P6" || Integer.parseInt(tokens.get(3)) != 255) {
        throw new IllegalArgumentException("Expected binary P6 PPM with maxval 255")
    }

    return [
        Integer.parseInt(tokens.get(1)),
        Integer.parseInt(tokens.get(2)),
        i + 1
    ] as int[]
}

@CompileStatic
void runImageProcessing(String inputPath, String outputPath, int outW, int outH) {
    byte[] raw = Files.readAllBytes(Paths.get(inputPath))
    int[] header = parseP6Header(raw)
    int inW = header[0]
    int inH = header[1]
    int offset = header[2]
    int inPixels = inW * inH

    double[] gray = new double[inPixels]
    int p = offset
    for (int i = 0; i < inPixels; i++) {
        int r = raw[p] & 0xFF
        int g = raw[p + 1] & 0xFF
        int b = raw[p + 2] & 0xFF
        gray[i] = 0.299d * r + 0.587d * g + 0.114d * b
        p += 3
    }

    int outPixels = outW * outH
    double[] resized = new double[outPixels]
    int[] x0Arr = new int[outW]
    int[] x1Arr = new int[outW]
    double[] fxArr = new double[outW]

    for (int dx = 0; dx < outW; dx++) {
        double sx = outW > 1 ? ((double) dx * (inW - 1)) / (double) (outW - 1) : 0.0d
        int x0 = (int) Math.floor(sx)
        x0Arr[dx] = x0
        x1Arr[dx] = Math.min(x0 + 1, inW - 1)
        fxArr[dx] = sx - (double) x0
    }

    for (int dy = 0; dy < outH; dy++) {
        double sy = outH > 1 ? ((double) dy * (inH - 1)) / (double) (outH - 1) : 0.0d
        int y0 = (int) Math.floor(sy)
        int y1 = Math.min(y0 + 1, inH - 1)
        double fy = sy - (double) y0
        double oneMinusFy = 1.0d - fy
        int row0 = y0 * inW
        int row1 = y1 * inW
        int dstRow = dy * outW

        for (int dx = 0; dx < outW; dx++) {
            int x0 = x0Arr[dx]
            int x1 = x1Arr[dx]
            double fx = fxArr[dx]
            double oneMinusFx = 1.0d - fx
            resized[dstRow + dx] =
                oneMinusFx * oneMinusFy * gray[row0 + x0] +
                fx * oneMinusFy * gray[row0 + x1] +
                oneMinusFx * fy * gray[row1 + x0] +
                fx * fy * gray[row1 + x1]
        }
    }

    int[] xm2 = new int[outW]
    int[] xm1 = new int[outW]
    int[] xp1 = new int[outW]
    int[] xp2 = new int[outW]
    for (int x = 0; x < outW; x++) {
        xm2[x] = clampInt(x - 2, 0, outW - 1)
        xm1[x] = clampInt(x - 1, 0, outW - 1)
        xp1[x] = clampInt(x + 1, 0, outW - 1)
        xp2[x] = clampInt(x + 2, 0, outW - 1)
    }

    double[] horiz = new double[outPixels]
    for (int y = 0; y < outH; y++) {
        int row = y * outW
        for (int x = 0; x < outW; x++) {
            horiz[row + x] =
                resized[row + xm2[x]] +
                4.0d * resized[row + xm1[x]] +
                6.0d * resized[row + x] +
                4.0d * resized[row + xp1[x]] +
                resized[row + xp2[x]]
        }
    }

    double[] blurred = new double[outPixels]
    for (int y = 0; y < outH; y++) {
        int ym2 = clampInt(y - 2, 0, outH - 1) * outW
        int ym1 = clampInt(y - 1, 0, outH - 1) * outW
        int y0 = y * outW
        int yp1 = clampInt(y + 1, 0, outH - 1) * outW
        int yp2 = clampInt(y + 2, 0, outH - 1) * outW
        for (int x = 0; x < outW; x++) {
            blurred[y0 + x] = (
                horiz[ym2 + x] +
                4.0d * horiz[ym1 + x] +
                6.0d * horiz[y0 + x] +
                4.0d * horiz[yp1 + x] +
                horiz[yp2 + x]
            ) / 256.0d
        }
    }

    double[] edges = new double[outPixels]
    double minVal = Double.POSITIVE_INFINITY
    double maxVal = Double.NEGATIVE_INFINITY
    for (int y = 0; y < outH; y++) {
        int ym1 = clampInt(y - 1, 0, outH - 1) * outW
        int y0 = y * outW
        int yp1 = clampInt(y + 1, 0, outH - 1) * outW
        for (int x = 0; x < outW; x++) {
            int l = xm1[x]
            int r = xp1[x]
            double tl = blurred[ym1 + l]
            double tc = blurred[ym1 + x]
            double tr = blurred[ym1 + r]
            double ml = blurred[y0 + l]
            double mr = blurred[y0 + r]
            double bl = blurred[yp1 + l]
            double bc = blurred[yp1 + x]
            double br = blurred[yp1 + r]
            double gx = -tl + tr - 2.0d * ml + 2.0d * mr - bl + br
            double gy = -tl - 2.0d * tc - tr + bl + 2.0d * bc + br
            double mag = Math.hypot(gx, gy)
            edges[y0 + x] = mag
            if (mag < minVal) minVal = mag
            if (mag > maxVal) maxVal = mag
        }
    }

    byte[] outBytes = new byte[outPixels]
    double span = maxVal - minVal
    int minByte = 255
    int maxByte = 0
    long total = 0L

    if (span < 1e-12d) {
        minByte = 0
        maxByte = 0
    } else {
        double scale = 255.0d / span
        for (int i = 0; i < outPixels; i++) {
            int val = clampInt((int) Math.floor((edges[i] - minVal) * scale + 0.5d), 0, 255)
            outBytes[i] = (byte) val
            if (val < minByte) minByte = val
            if (val > maxByte) maxByte = val
            total += val
        }
    }

    byte[] pgmHeader = "P5\n${outW} ${outH}\n255\n".getBytes(StandardCharsets.US_ASCII)
    byte[] combined = new byte[pgmHeader.length + outBytes.length]
    System.arraycopy(pgmHeader, 0, combined, 0, pgmHeader.length)
    System.arraycopy(outBytes, 0, combined, pgmHeader.length, outBytes.length)
    Files.write(Paths.get(outputPath), combined)

    double mean = (double) total / (double) outPixels
    println String.format(
        Locale.ROOT,
        "dimensions %dx%d min %d max %d mean %.4f sum %d",
        outW,
        outH,
        minByte,
        maxByte,
        mean,
        total
    )
}

if (args.length < 4) {
    System.err.println "Usage: main.groovy <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
    System.exit(1)
}

runImageProcessing(args[0], args[1], Integer.parseInt(args[2]), Integer.parseInt(args[3]))
