% S-Lang loads external C shared libraries via import("module") exposing SLang_Intrin_Fun_Type tables
% Standard C math/stdlib intrinsics are bound directly across the C FFI boundary
define c_abs(value)
{
   return abs(int(value));
}

vmessage("c_abs(-42) = %d", c_abs(-42));
vmessage("c_abs(17)  = %d", c_abs(17));
