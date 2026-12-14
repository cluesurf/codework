import std.stdio : writeln;

extern (C) struct PacketHeader {
    ubyte tag;
    ubyte flags;
    ushort length;
}

static assert(PacketHeader.sizeof == 4);
static assert(PacketHeader.tag.offsetof == 0);
static assert(PacketHeader.flags.offsetof == 1);
static assert(PacketHeader.length.offsetof == 2);

void main() {
    writeln(PacketHeader.sizeof, " ", PacketHeader.tag.offsetof, " ",
        PacketHeader.flags.offsetof, " ", PacketHeader.length.offsetof);
}
