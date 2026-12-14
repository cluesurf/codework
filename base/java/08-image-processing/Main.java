import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class Main {
    private static int clampInt(int value, int lo, int hi) {
        if (value < lo) return lo;
        if (value > hi) return hi;
        return value;
    }

    private record P6Header(int width, int height, int offset) {}

    private static P6Header parseP6Header(byte[] raw) {
        int index = 0;
        int len = raw.length;
        List<String> tokens = new ArrayList<>(4);
        while (tokens.size() < 4 && index < len) {
            while (index < len) {
                int b = raw[index] & 0xFF;
                if (b != 32 && b != 9 && b != 10 && b != 13) break;
                index++;
            }
            if (index < len && (raw[index] & 0xFF) == 35) {
                while (index < len && (raw[index] & 0xFF) != 10) index++;
                continue;
            }
            int start = index;
            while (index < len) {
                int b = raw[index] & 0xFF;
                if (b == 32 || b == 9 || b == 10 || b == 13 || b == 35) break;
                index++;
            }
            if (index > start) {
                tokens.add(new String(raw, start, index - start, StandardCharsets.US_ASCII));
            }
        }
        if (tokens.size() < 4 || !"P6".equals(tokens.get(0)) || Integer.parseInt(tokens.get(3)) != 255) {
            throw new IllegalArgumentException("Expected binary P6 PPM with maxval 255");
        }
        return new P6Header(Integer.parseInt(tokens.get(1)), Integer.parseInt(tokens.get(2)), index + 1);
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 4) {
            System.err.println("Usage: java Main <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
            System.exit(1);
        }

        Path inputPath = Path.of(args[0]);
        Path outputPath = Path.of(args[1]);
        int outW = Integer.parseInt(args[2]);
        int outH = Integer.parseInt(args[3]);

        byte[] raw = Files.readAllBytes(inputPath);
        P6Header header = parseP6Header(raw);
        int inW = header.width();
        int inH = header.height();
        int offset = header.offset();

        double[] gray = new double[inW * inH];
        for (int i = 0; i < inW * inH; i++) {
            int p = offset + i * 3;
            int r = raw[p] & 0xFF;
            int g = raw[p + 1] & 0xFF;
            int b = raw[p + 2] & 0xFF;
            gray[i] = 0.299 * r + 0.587 * g + 0.114 * b;
        }

        int outCount = outW * outH;
        double[] resized = new double[outCount];
        for (int dy = 0; dy < outH; dy++) {
            double sy = outH > 1 ? (double) dy * (inH - 1) / (outH - 1) : 0.0;
            int y0 = (int) Math.floor(sy);
            int y1 = Math.min(y0 + 1, inH - 1);
            double fy = sy - y0;
            double oneMinusFy = 1.0 - fy;
            int rowY0 = y0 * inW;
            int rowY1 = y1 * inW;
            int outRow = dy * outW;
            for (int dx = 0; dx < outW; dx++) {
                double sx = outW > 1 ? (double) dx * (inW - 1) / (outW - 1) : 0.0;
                int x0 = (int) Math.floor(sx);
                int x1 = Math.min(x0 + 1, inW - 1);
                double fx = sx - x0;
                double oneMinusFx = 1.0 - fx;
                resized[outRow + dx] =
                    oneMinusFx * oneMinusFy * gray[rowY0 + x0] +
                    fx * oneMinusFy * gray[rowY0 + x1] +
                    oneMinusFx * fy * gray[rowY1 + x0] +
                    fx * fy * gray[rowY1 + x1];
            }
        }

        double[] weights = {1.0, 4.0, 6.0, 4.0, 1.0};
        double[] blurred = new double[outCount];
        for (int y = 0; y < outH; y++) {
            int outRow = y * outW;
            for (int x = 0; x < outW; x++) {
                double acc = 0.0;
                for (int ky = -2; ky <= 2; ky++) {
                    int sy = clampInt(y + ky, 0, outH - 1) * outW;
                    double wy = weights[ky + 2];
                    for (int kx = -2; kx <= 2; kx++) {
                        int sx = clampInt(x + kx, 0, outW - 1);
                        acc += resized[sy + sx] * wy * weights[kx + 2];
                    }
                }
                blurred[outRow + x] = acc / 256.0;
            }
        }

        double[] edges = new double[outCount];
        double minVal = Double.POSITIVE_INFINITY;
        double maxVal = Double.NEGATIVE_INFINITY;
        for (int y = 0; y < outH; y++) {
            int ym1 = clampInt(y - 1, 0, outH - 1) * outW;
            int y0 = y * outW;
            int yp1 = clampInt(y + 1, 0, outH - 1) * outW;
            for (int x = 0; x < outW; x++) {
                int xm1 = clampInt(x - 1, 0, outW - 1);
                int xp1 = clampInt(x + 1, 0, outW - 1);
                double gx =
                    -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
                    2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
                    blurred[yp1 + xm1] + blurred[yp1 + xp1];
                double gy =
                    -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
                    blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1];
                double mag = Math.hypot(gx, gy);
                edges[y0 + x] = mag;
                if (mag < minVal) minVal = mag;
                if (mag > maxVal) maxVal = mag;
            }
        }

        byte[] headerBytes = ("P5\n" + outW + " " + outH + "\n255\n").getBytes(StandardCharsets.US_ASCII);
        byte[] outBytes = new byte[headerBytes.length + outCount];
        System.arraycopy(headerBytes, 0, outBytes, 0, headerBytes.length);

        double span = maxVal - minVal;
        int minByte = 255;
        int maxByte = 0;
        long pixelSum = 0L;

        for (int i = 0; i < outCount; i++) {
            int value = span < 1e-12
                ? 0
                : clampInt((int) Math.floor((edges[i] - minVal) * 255.0 / span + 0.5), 0, 255);
            outBytes[headerBytes.length + i] = (byte) value;
            if (value < minByte) minByte = value;
            if (value > maxByte) maxByte = value;
            pixelSum += value;
        }

        Files.write(outputPath, outBytes);

        double mean = (double) pixelSum / (double) outCount;
        System.out.println(
            "dimensions " + outW + "x" + outH +
            " min " + minByte +
            " max " + maxByte +
            " mean " + String.format(Locale.US, "%.4f", mean) +
            " sum " + pixelSum
        );
    }
}
