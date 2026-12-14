let
  hexDigits = [ "0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "a" "b" "c" "d" "e" "f" ];
  toHex =
    n:
    let
      q = n / 16;
      r = n - q * 16;
      digit = builtins.elemAt hexDigits r;
    in
    if q == 0 then digit else toHex q + digit;
  decCodec = { encode = n: toString n; };
  hexCodec = { encode = n: toHex n; };
  runCodec =
    useHex: value:
    let
      codec = if useHex then hexCodec else decCodec;
    in
    codec.encode value;
in
assert runCodec false 255 == "255";
assert runCodec true 255 == "ff";
{
  inherit decCodec hexCodec runCodec;
  dec = runCodec false 255;
  hex = runCodec true 255;
}
