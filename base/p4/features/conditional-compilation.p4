#include <core.p4>

#ifdef TARGET_WINDOWS
const bit<8> PLATFORM_SEP = 8w0x5C; // '\'
#else
const bit<8> PLATFORM_SEP = 8w0x2F; // '/'
#endif

bit<8> platform_sep() {
    return PLATFORM_SEP;
}
