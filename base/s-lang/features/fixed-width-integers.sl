% Native integer types map directly to C widths verified with sizeof_pack
variable small = typecast(127, Char_Type);
variable port = typecast(65535, UShort_Type);
variable counter = typecast(1000000000000LL, LLong_Type);

vmessage("Char_Type:   val=%d bytes=%u", small, sizeof_pack("c"));
vmessage("UShort_Type: val=%u bytes=%u", port, sizeof_pack("H"));
vmessage("LLong_Type:  val=%lld bytes=%u", counter, sizeof_pack("q"));
