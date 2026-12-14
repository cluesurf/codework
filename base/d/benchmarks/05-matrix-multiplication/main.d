import core.stdc.stdlib : exit;
import std.ascii : isWhite;
import std.conv : to;
import std.file : readText;
import std.stdio : stderr, writefln;

void matmul(size_t n, const double[] a, const double[] b, double[] c) {
    for (size_t i = 0; i < n; i++) {
        size_t iRow = i * n;
        for (size_t k = 0; k < n; k++) {
            double aik = a[iRow + k];
            size_t kRow = k * n;
            for (size_t j = 0; j < n; j++) {
                c[iRow + j] += aik * b[kRow + j];
            }
        }
    }
}

string nextToken(string content, ref size_t pos) {
    size_t len = content.length;
    while (pos < len && isWhite(content[pos])) {
        pos++;
    }
    if (pos >= len) {
        return null;
    }
    size_t start = pos;
    while (pos < len && !isWhite(content[pos])) {
        pos++;
    }
    return content[start .. pos];
}

void main(string[] args) {
    if (args.length < 2) {
        stderr.writeln("Usage: program <input_file>");
        exit(1);
    }

    string content = readText(args[1]);
    size_t pos = 0;
    string nTok = nextToken(content, pos);
    if (nTok is null) {
        stderr.writeln("Invalid matrix size");
        exit(1);
    }
    size_t n = to!size_t(nTok);
    if (n == 0) {
        stderr.writeln("Invalid matrix size");
        exit(1);
    }

    size_t count = n * n;
    double[] a = new double[count];
    double[] b = new double[count];
    double[] c = new double[count];
    c[] = 0.0;

    for (size_t i = 0; i < count; i++) {
        string tok = nextToken(content, pos);
        if (tok is null) {
            stderr.writeln("Unexpected end of matrix A");
            exit(1);
        }
        a[i] = to!double(tok);
    }
    for (size_t i = 0; i < count; i++) {
        string tok = nextToken(content, pos);
        if (tok is null) {
            stderr.writeln("Unexpected end of matrix B");
            exit(1);
        }
        b[i] = to!double(tok);
    }

    matmul(n, a, b, c);

    double trace = 0.0;
    for (size_t i = 0; i < n; i++) {
        trace += c[i * n + i];
    }
    double sum = 0.0;
    for (size_t i = 0; i < count; i++) {
        sum += c[i];
    }

    size_t mid = n / 2;
    writefln("size %d", n);
    writefln("trace %.6f", trace);
    writefln("sum %.6f", sum);
    writefln("corners %.6f %.6f %.6f", c[0], c[mid * n + mid], c[count - 1]);
}
