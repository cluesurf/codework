use v5.40;

my $small_bytes   = pack("c", 127);
my $port_bytes    = pack("S", 65535);
my $counter_bytes = pack("q", 1_000_000_000_000);

say "Int8: bytes=",   length($small_bytes),   " value=", unpack("c", $small_bytes);
say "UInt16: bytes=", length($port_bytes),    " value=", unpack("S", $port_bytes);
say "Int64: bytes=",  length($counter_bytes), " value=", unpack("q", $counter_bytes);
