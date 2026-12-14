define constant <int8>   = limited(<integer>, min: -128, max: 127);
define constant <uint16> = limited(<integer>, min: 0, max: 65535);

define function width-sizes () => (b1 :: <integer>, b2 :: <integer>, b8 :: <integer>)
  let small :: <int8> = 127;
  let port :: <uint16> = 65535;
  let counter :: <double-integer> = as(<double-integer>, 1000000000000);
  values(size-of(<C-signed-char>),
         size-of(<C-unsigned-short>),
         size-of(<C-signed-long-long>))
end function;

width-sizes(); // 1, 2, 8
