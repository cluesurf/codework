import core.stdc.stdlib : exit;
import core.thread : Thread;
import std.algorithm : min;
import std.conv : to;
import std.file : read;
import std.format : format;
import std.math : floor, hypot;
import std.stdio : File, stderr, writefln;

size_t clampSize(long v, long lo, long hi) {
    if (v < lo) return cast(size_t) lo;
    if (v > hi) return cast(size_t) hi;
    return cast(size_t) v;
}

void parseP6Header(
    const(ubyte)[] buf,
    out size_t outW,
    out size_t outH,
    out size_t outOffset
) {
    size_t i = 0;
    size_t len = buf.length;
    string[4] tokens;
    size_t tokCount = 0;

    while (tokCount < 4 && i < len) {
        while (i < len && (buf[i] == ' ' || buf[i] == '\t' || buf[i] == '\n' || buf[i] == '\r')) {
            i++;
        }
        if (i < len && buf[i] == '#') {
            while (i < len && buf[i] != '\n') {
                i++;
            }
            continue;
        }
        size_t start = i;
        while (i < len && buf[i] != ' ' && buf[i] != '\t' && buf[i] != '\n' && buf[i] != '\r' && buf[i] != '#') {
            i++;
        }
        if (i > start) {
            tokens[tokCount++] = cast(string) buf[start .. i];
        }
    }

    if (tokCount < 4 || tokens[0] != "P6" || to!long(tokens[3]) != 255) {
        stderr.writeln("Invalid P6 PPM header");
        exit(1);
    }

    outW = to!size_t(tokens[1]);
    outH = to!size_t(tokens[2]);
    outOffset = i + 1;
}

struct StageTask {
    const(double)[] src;
    double[] dst;
    size_t inW;
    size_t inH;
    size_t outW;
    size_t outH;
    size_t yStart;
    size_t yEnd;
    double localMin = double.infinity;
    double localMax = -double.infinity;
}

void resizeWorker(ref StageTask t) {
    for (size_t dy = t.yStart; dy < t.yEnd; dy++) {
        double sy = t.outH > 1 ? (cast(double) dy * cast(double)(t.inH - 1)) / cast(double)(t.outH - 1) : 0.0;
        size_t y0 = cast(size_t) floor(sy);
        size_t y1 = y0 + 1 < t.inH ? y0 + 1 : t.inH - 1;
        double fy = sy - cast(double) y0;
        size_t dstRow = dy * t.outW;
        for (size_t dx = 0; dx < t.outW; dx++) {
            double sx = t.outW > 1 ? (cast(double) dx * cast(double)(t.inW - 1)) / cast(double)(t.outW - 1) : 0.0;
            size_t x0 = cast(size_t) floor(sx);
            size_t x1 = x0 + 1 < t.inW ? x0 + 1 : t.inW - 1;
            double fx = sx - cast(double) x0;
            double v00 = t.src[y0 * t.inW + x0];
            double v10 = t.src[y0 * t.inW + x1];
            double v01 = t.src[y1 * t.inW + x0];
            double v11 = t.src[y1 * t.inW + x1];
            t.dst[dstRow + dx] = (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11;
        }
    }
}

void blurWorker(ref StageTask t) {
    static immutable double[5] weights = [1.0, 4.0, 6.0, 4.0, 1.0];
    long maxX = cast(long) t.outW - 1;
    long maxY = cast(long) t.outH - 1;

    for (size_t y = t.yStart; y < t.yEnd; y++) {
        size_t dstRow = y * t.outW;
        for (size_t x = 0; x < t.outW; x++) {
            double acc = 0.0;
            for (long ky = -2; ky <= 2; ky++) {
                size_t sy = clampSize(cast(long) y + ky, 0, maxY);
                double wy = weights[cast(size_t)(ky + 2)];
                size_t srcRow = sy * t.outW;
                for (long kx = -2; kx <= 2; kx++) {
                    size_t sx = clampSize(cast(long) x + kx, 0, maxX);
                    acc += t.src[srcRow + sx] * wy * weights[cast(size_t)(kx + 2)];
                }
            }
            t.dst[dstRow + x] = acc / 256.0;
        }
    }
}

void sobelWorker(ref StageTask t) {
    long maxX = cast(long) t.outW - 1;
    long maxY = cast(long) t.outH - 1;
    double localMin = double.infinity;
    double localMax = -double.infinity;

    for (size_t y = t.yStart; y < t.yEnd; y++) {
        size_t ym1 = clampSize(cast(long) y - 1, 0, maxY) * t.outW;
        size_t y0 = y * t.outW;
        size_t yp1 = clampSize(cast(long) y + 1, 0, maxY) * t.outW;
        for (size_t x = 0; x < t.outW; x++) {
            size_t xm1 = clampSize(cast(long) x - 1, 0, maxX);
            size_t xp1 = clampSize(cast(long) x + 1, 0, maxX);
            double gx = -t.src[ym1 + xm1] + t.src[ym1 + xp1]
                - 2.0 * t.src[y0 + xm1] + 2.0 * t.src[y0 + xp1]
                - t.src[yp1 + xm1] + t.src[yp1 + xp1];
            double gy = -t.src[ym1 + xm1] - 2.0 * t.src[ym1 + x] - t.src[ym1 + xp1]
                + t.src[yp1 + xm1] + 2.0 * t.src[yp1 + x] + t.src[yp1 + xp1];
            double mag = hypot(gx, gy);
            t.dst[y0 + x] = mag;
            if (mag < localMin) localMin = mag;
            if (mag > localMax) localMax = mag;
        }
    }
    t.localMin = localMin;
    t.localMax = localMax;
}

final class StageThread : Thread {
    void function(ref StageTask) fn;
    StageTask* task;

    this(void function(ref StageTask) fn, StageTask* task) {
        this.fn = fn;
        this.task = task;
        super(&run);
    }

    void run() {
        fn(*task);
    }
}

void runStage(void function(ref StageTask) fn, StageTask[] tasks) {
    if (tasks.length <= 1) {
        fn(tasks[0]);
        return;
    }
    StageThread[] threads = new StageThread[tasks.length];
    foreach (i; 0 .. tasks.length) {
        threads[i] = new StageThread(fn, &tasks[i]);
        threads[i].start();
    }
    foreach (t; threads) {
        t.join();
    }
}

void main(string[] args) {
    if (args.length < 5) {
        stderr.writeln("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
        exit(1);
    }

    string inputPath = args[1];
    string outputPath = args[2];
    size_t outW = to!size_t(args[3]);
    size_t outH = to!size_t(args[4]);
    size_t workers = 1;
    if (args.length > 5) {
        long w = to!long(args[5]);
        workers = w > 1 ? cast(size_t) w : 1;
    }
    if (outW == 0 || outH == 0) {
        stderr.writeln("Invalid output dimensions");
        exit(1);
    }

    const(ubyte)[] raw = cast(const(ubyte)[]) read(inputPath);
    size_t inW = 0;
    size_t inH = 0;
    size_t offset = 0;
    parseP6Header(raw, inW, inH, offset);

    size_t inCount = inW * inH;
    if (raw.length < offset + inCount * 3) {
        stderr.writeln("Truncated P6 pixel payload");
        exit(1);
    }

    double[] gray = new double[inCount];
    for (size_t i = 0; i < inCount; i++) {
        size_t p = offset + i * 3;
        gray[i] = 0.299 * cast(double) raw[p] + 0.587 * cast(double) raw[p + 1] + 0.114 * cast(double) raw[p + 2];
    }

    size_t outCount = outW * outH;
    double[] resized = new double[outCount];
    double[] blurred = new double[outCount];
    double[] edges = new double[outCount];
    ubyte[] pixels = new ubyte[outCount];

    size_t threadCount = min(workers, outH);
    if (threadCount < 1) {
        threadCount = 1;
    }

    size_t rowsPerChunk = (outH + threadCount - 1) / threadCount;
    StageTask[] tasks;
    tasks.reserve(threadCount);
    for (size_t i = 0; i < threadCount; i++) {
        size_t yStart = i * rowsPerChunk;
        if (yStart >= outH) {
            break;
        }
        size_t yEnd = min(yStart + rowsPerChunk, outH);
        StageTask task;
        task.inW = inW;
        task.inH = inH;
        task.outW = outW;
        task.outH = outH;
        task.yStart = yStart;
        task.yEnd = yEnd;
        tasks ~= task;
    }

    foreach (ref task; tasks) {
        task.src = gray;
        task.dst = resized;
    }
    runStage(&resizeWorker, tasks);

    foreach (ref task; tasks) {
        task.src = resized;
        task.dst = blurred;
    }
    runStage(&blurWorker, tasks);

    foreach (ref task; tasks) {
        task.src = blurred;
        task.dst = edges;
        task.localMin = double.infinity;
        task.localMax = -double.infinity;
    }
    runStage(&sobelWorker, tasks);

    double minV = double.infinity;
    double maxV = -double.infinity;
    foreach (const ref task; tasks) {
        if (task.localMin < minV) minV = task.localMin;
        if (task.localMax > maxV) maxV = task.localMax;
    }

    double span = maxV - minV;
    ubyte minByte = 255;
    ubyte maxByte = 0;
    ulong sum = 0;

    for (size_t i = 0; i < outCount; i++) {
        ubyte val = 0;
        if (span >= 1e-12) {
            double scaled = floor(((edges[i] - minV) * 255.0) / span + 0.5);
            if (scaled < 0.0) {
                val = 0;
            } else if (scaled > 255.0) {
                val = 255;
            } else {
                val = cast(ubyte) scaled;
            }
        }
        pixels[i] = val;
        if (val < minByte) minByte = val;
        if (val > maxByte) maxByte = val;
        sum += cast(ulong) val;
    }

    auto outFile = File(outputPath, "wb");
    string header = format("P5\n%d %d\n255\n", outW, outH);
    outFile.rawWrite(cast(const(ubyte)[]) header);
    outFile.rawWrite(pixels);
    outFile.close();

    double mean = cast(double) sum / cast(double) outCount;
    writefln("dimensions %dx%d min %d max %d mean %.4f sum %d", outW, outH, minByte, maxByte, mean, sum);
}
