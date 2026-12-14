public function string of_fixed_widths ();
byte lby_small = 127
unsignedinteger lui_port = 65535
longlong ll_counter = 1000000000000

// Guaranteed widths: byte = 1 byte, unsignedinteger = 2 bytes, longlong = 8 bytes
RETURN String(lby_small) + ":" + String(lui_port) + ":" + String(ll_counter)
end function
