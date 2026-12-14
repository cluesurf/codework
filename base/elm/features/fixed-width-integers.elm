module FixedWidthIntegers exposing (byteWidths, counterBytes, portBytes, smallBytes)

import Bytes exposing (Bytes, Endianness(..))
import Bytes.Encode as Encode


smallBytes : Bytes
smallBytes =
    Encode.encode (Encode.signedInt8 127)


portBytes : Bytes
portBytes =
    Encode.encode (Encode.unsignedInt16 BE 65535)


-- 1000000000000 as big-endian 32-bit high and low words (8 bytes total).
counterBytes : Bytes
counterBytes =
    Encode.encode
        (Encode.sequence [ Encode.signedInt32 BE 232, Encode.unsignedInt32 BE 3567587328 ])


byteWidths : ( Int, Int, Int )
byteWidths =
    ( Bytes.width smallBytes, Bytes.width portBytes, Bytes.width counterBytes )
