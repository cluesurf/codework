import std.concurrency : receiveOnly, send, spawn, thisTid, Tid;
import std.stdio : writeln;

void worker(Tid parent) {
    parent.send(21);
}

void main() {
    spawn(&worker, thisTid);
    int received = receiveOnly!int();
    writeln(received * 2);
}
