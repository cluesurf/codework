use NativeCall;

my int8   $small   = 127;
my uint16 $port    = 65535;
my int64  $counter = 1_000_000_000_000;

say "int8: bytes={nativesizeof(int8)} value=$small";
say "uint16: bytes={nativesizeof(uint16)} value=$port";
say "int64: bytes={nativesizeof(int64)} value=$counter";
