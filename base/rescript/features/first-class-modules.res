module type Codec = {
  let encode: int => string
}

module DecCodec: Codec = {
  let encode = n => Int.toString(n)
}

module HexCodec: Codec = {
  let encode = n => Int.toString(n, ~radix=16)
}

let runCodec = (useHex: bool, value: int): string => {
  let codec = useHex ? module(HexCodec: Codec) : module(DecCodec: Codec)
  module C = unpack(codec)
  C.encode(value)
}

assert(runCodec(false, 255) == "255")
assert(runCodec(true, 255) == "ff")
Console.log((runCodec(false, 255), runCodec(true, 255)))
