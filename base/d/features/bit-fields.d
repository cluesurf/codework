import std.bitmanip : bitfields;
import std.stdio : writeln;

struct PacketFlags {
    mixin(bitfields!(
        ubyte, "protocolVersion", 3,
        ubyte, "priority", 2,
        ubyte, "active", 1,
        ubyte, "", 2,
    ));
}

void main() {
    PacketFlags flags;
    flags.protocolVersion = 5;
    flags.priority = 3;
    flags.active = 1;
    writeln(flags.protocolVersion, " ", flags.priority, " ", flags.active);
    writeln(PacketFlags.sizeof);
}
