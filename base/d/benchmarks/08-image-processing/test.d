import code;
import core.stdc.stdlib : exit;
import std.conv : to;
import std.file : read;
import std.stdio : File, stderr, writefln;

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
    auto res = processImage(raw, outW, outH, workers);

    auto outFile = File(outputPath, "wb");
    outFile.rawWrite(cast(const(ubyte)[]) res.header);
    outFile.rawWrite(res.pixels);
    outFile.close();

    writefln(
        "dimensions %dx%d min %d max %d mean %.4f sum %d",
        res.width,
        res.height,
        res.minByte,
        res.maxByte,
        res.mean,
        res.sum
    );
}
