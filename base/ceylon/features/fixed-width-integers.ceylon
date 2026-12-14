// Ceylon defines 8-bit Byte and 64-bit Integer (on the JVM runtime).
shared void run() {
    Byte small = Byte(127);
    Integer port = 65535;
    Integer counter = 1_000_000_000_000;
    Integer byteWidth = 1;
    Integer integerWidth = runtime.integerSize / 8;
    print("small=``small.signed`` (``byteWidth`` byte)");
    print("port=``port`` (``integerWidth``-byte Integer)");
    print("counter=``counter`` (``integerWidth`` bytes)");
}
