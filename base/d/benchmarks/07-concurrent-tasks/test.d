import code;
import core.stdc.stdlib : exit;
import std.conv : to;
import std.file : readText;
import std.stdio : stderr, writefln;
import std.string : splitLines, strip;

version (Posix) {
    import core.sys.posix.signal : SIG_IGN, signal, SIGPIPE;
}

void main(string[] args) {
    if (args.length < 3) {
        stderr.writeln("Usage: program <base_url> <jobs_file> <concurrency>");
        exit(1);
    }

    version (Posix) {
        signal(SIGPIPE, SIG_IGN);
    }

    string baseUrl = args[1];
    string jobsPath = args[2];
    size_t concurrency = 4;
    if (args.length > 3) {
        long parsed = to!long(args[3]);
        concurrency = parsed > 1 ? cast(size_t) parsed : 1;
    }

    string content = readText(jobsPath);
    Job[] jobs;
    foreach (rawLine; content.splitLines()) {
        string line = strip(rawLine);
        if (line.length == 0 || line[0] == '#') {
            continue;
        }
        size_t i = 0;
        while (i < line.length && line[i] != ' ' && line[i] != '\t') {
            i++;
        }
        string id = line[0 .. i];
        while (i < line.length && (line[i] == ' ' || line[i] == '\t')) {
            i++;
        }
        if (i < line.length) {
            long timeoutMs = to!long(strip(line[i .. $]));
            jobs ~= Job(id, timeoutMs);
        }
    }

    JobResult[] results = runAllJobs(baseUrl, jobs, concurrency);

    size_t completed = 0;
    size_t failed = 0;
    long checksum = 0;

    foreach (res; results) {
        final switch (res.kind) {
            case OutcomeKind.ok:
                completed++;
                checksum += res.detail;
                writefln("%s ok %d", res.id, res.detail);
                break;
            case OutcomeKind.httpError:
                failed++;
                writefln("%s http_error %d", res.id, res.detail);
                break;
            case OutcomeKind.timeout:
                failed++;
                writefln("%s timeout", res.id);
                break;
        }
    }
    writefln("completed %d failed %d checksum %d", completed, failed, checksum);
}
