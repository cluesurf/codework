package demo {
    import flash.utils.ByteArray;

    public class Widths {
        public static function main():void {
            var signed32:int = 127;            // fixed 32-bit signed
            var unsigned32:uint = 65535;       // fixed 32-bit unsigned
            var buf:ByteArray = new ByteArray();
            buf.writeByte(signed32);           // 1 byte
            buf.writeShort(unsigned32);        // 2 bytes
            buf.writeDouble(1000000000000);    // 8 bytes
            trace(buf.length);                 // 11 bytes total (1 + 2 + 8)
        }
    }
}
