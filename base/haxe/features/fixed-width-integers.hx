import haxe.Int64;
import haxe.io.Bytes;

class Main {
    static function main() {
        final small:Int = 127;
        final port:Int = 65535;
        final counter:Int64 = Int64.parseString("1000000000000");

        final buffer = Bytes.alloc(11);
        buffer.set(0, small);          // 1 byte (Int8)
        buffer.setUInt16(1, port);     // 2 bytes (UInt16)
        buffer.setInt64(3, counter);   // 8 bytes (Int64)

        trace('int8=${buffer.get(0)} (1B)');
        trace('uint16=${buffer.getUInt16(1)} (2B)');
        trace('int64=${buffer.getInt64(3)} (8B)');
    }
}
