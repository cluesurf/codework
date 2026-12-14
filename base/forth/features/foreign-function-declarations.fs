\ Gforth libcc foreign function interface binding libc abs(int) -> int
c-library libc-abs
\c #include <stdlib.h>
c-function c-abs abs n -- n
end-c-library

-42 c-abs . cr \ 42
17 c-abs . cr  \ 17
