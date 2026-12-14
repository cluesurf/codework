NB. Standard dll utility (wrapping foreign 15!:0) calls external libc C functions.
require 'dll'

libc =: '/lib/x86_64-linux-gnu/libc.so.6'
c_abs =: 3 : '> 0 { ((libc , '' abs i i'') cd < y)'

r1 =: c_abs _42   NB. 42
r2 =: c_abs 17    NB. 17
ok =: (r1 = 42) *. (r2 = 17)
