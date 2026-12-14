-- Fixed-width integer arithmetic in Futhark wraps modulo 2^N without trapping.
def wrapping_add (a: u8) (b: u8) : u8 =
  a + b

def wrapping_sub (a: u8) (b: u8) : u8 =
  a - b

entry main : (u8, u8) =
  (wrapping_add 250u8 10u8, wrapping_sub 2u8 5u8)
