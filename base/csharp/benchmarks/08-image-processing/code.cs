using System.Globalization;
using System.Text;
using System.Threading.Tasks;

readonly record struct ImageOutput(byte[] PgmBytes, int MinByte, int MaxByte, double Mean, long PixelSum);

static class Code
{
    private static int ClampInt(int value, int lo, int hi) => value < lo ? lo : value > hi ? hi : value;

    private static void RunRows(int workers, int rowCount, Action<int> body)
    {
        if (workers <= 1)
        {
            for (int y = 0; y < rowCount; y++)
            {
                body(y);
            }
        }
        else
        {
            var options = new ParallelOptions { MaxDegreeOfParallelism = workers };
            Parallel.For(0, rowCount, options, body);
        }
    }

    private static (int width, int height, int offset) ParseP6Header(byte[] raw)
    {
        int index = 0;
        int len = raw.Length;
        var tokens = new List<string>(4);
        while (tokens.Count < 4 && index < len)
        {
            while (index < len)
            {
                byte b = raw[index];
                if (b != 32 && b != 9 && b != 10 && b != 13) break;
                index++;
            }
            if (index < len && raw[index] == 35)
            {
                while (index < len && raw[index] != 10) index++;
                continue;
            }
            int start = index;
            while (index < len)
            {
                byte b = raw[index];
                if (b == 32 || b == 9 || b == 10 || b == 13 || b == 35) break;
                index++;
            }
            if (index > start)
            {
                tokens.Add(Encoding.ASCII.GetString(raw, start, index - start));
            }
        }
        if (tokens.Count < 4 || tokens[0] != "P6" || int.Parse(tokens[3], CultureInfo.InvariantCulture) != 255)
        {
            throw new InvalidOperationException("Expected binary P6 PPM with maxval 255");
        }
        return (int.Parse(tokens[1], CultureInfo.InvariantCulture), int.Parse(tokens[2], CultureInfo.InvariantCulture), index + 1);
    }

    public static ImageOutput ProcessImage(byte[] raw, int outW, int outH, int workers = 1)
    {
        var (inW, inH, offset) = ParseP6Header(raw);

        var gray = new double[inW * inH];
        for (int i = 0; i < inW * inH; i++)
        {
            int p = offset + i * 3;
            gray[i] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2];
        }

        int outCount = outW * outH;
        var resized = new double[outCount];
        RunRows(workers, outH, dy =>
        {
            double sy = outH > 1 ? (double)dy * (inH - 1) / (outH - 1) : 0.0;
            int y0 = (int)Math.Floor(sy);
            int y1 = Math.Min(y0 + 1, inH - 1);
            double fy = sy - y0;
            double oneMinusFy = 1.0 - fy;
            int rowY0 = y0 * inW;
            int rowY1 = y1 * inW;
            int outRow = dy * outW;
            for (int dx = 0; dx < outW; dx++)
            {
                double sx = outW > 1 ? (double)dx * (inW - 1) / (outW - 1) : 0.0;
                int x0 = (int)Math.Floor(sx);
                int x1 = Math.Min(x0 + 1, inW - 1);
                double fx = sx - x0;
                double oneMinusFx = 1.0 - fx;
                resized[outRow + dx] =
                    oneMinusFx * oneMinusFy * gray[rowY0 + x0] +
                    fx * oneMinusFy * gray[rowY0 + x1] +
                    oneMinusFx * fy * gray[rowY1 + x0] +
                    fx * fy * gray[rowY1 + x1];
            }
        });

        double[] weights = [1.0, 4.0, 6.0, 4.0, 1.0];
        var blurred = new double[outCount];
        RunRows(workers, outH, y =>
        {
            int outRow = y * outW;
            for (int x = 0; x < outW; x++)
            {
                double acc = 0.0;
                for (int ky = -2; ky <= 2; ky++)
                {
                    int sy = ClampInt(y + ky, 0, outH - 1) * outW;
                    double wy = weights[ky + 2];
                    for (int kx = -2; kx <= 2; kx++)
                    {
                        int sx = ClampInt(x + kx, 0, outW - 1);
                        acc += resized[sy + sx] * wy * weights[kx + 2];
                    }
                }
                blurred[outRow + x] = acc / 256.0;
            }
        });

        var edges = new double[outCount];
        RunRows(workers, outH, y =>
        {
            int ym1 = ClampInt(y - 1, 0, outH - 1) * outW;
            int y0 = y * outW;
            int yp1 = ClampInt(y + 1, 0, outH - 1) * outW;
            for (int x = 0; x < outW; x++)
            {
                int xm1 = ClampInt(x - 1, 0, outW - 1);
                int xp1 = ClampInt(x + 1, 0, outW - 1);
                double gx =
                    -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
                    2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
                    blurred[yp1 + xm1] + blurred[yp1 + xp1];
                double gy =
                    -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
                    blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1];
                edges[y0 + x] = Math.Sqrt(gx * gx + gy * gy);
            }
        });

        double minVal = double.PositiveInfinity;
        double maxVal = double.NegativeInfinity;
        for (int i = 0; i < outCount; i++)
        {
            double mag = edges[i];
            if (mag < minVal) minVal = mag;
            if (mag > maxVal) maxVal = mag;
        }

        byte[] headerBytes = Encoding.ASCII.GetBytes($"P5\n{outW} {outH}\n255\n");
        var outBytes = new byte[headerBytes.Length + outCount];
        Buffer.BlockCopy(headerBytes, 0, outBytes, 0, headerBytes.Length);

        double span = maxVal - minVal;
        int minByte = 255;
        int maxByte = 0;
        long pixelSum = 0;

        for (int i = 0; i < outCount; i++)
        {
            int value = span < 1e-12
                ? 0
                : ClampInt((int)Math.Floor((edges[i] - minVal) * 255.0 / span + 0.5), 0, 255);
            outBytes[headerBytes.Length + i] = (byte)value;
            if (value < minByte) minByte = value;
            if (value > maxByte) maxByte = value;
            pixelSum += value;
        }

        double mean = (double)pixelSum / outCount;
        return new ImageOutput(outBytes, minByte, maxByte, mean, pixelSum);
    }
}
