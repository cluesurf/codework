module LayoutCompatibility (PacketHeader (..), headerOffsets) where

import Data.Word (Word16, Word8)
import Foreign.Storable (Storable (..))

data PacketHeader = PacketHeader
  { tag :: Word8, flags :: Word8, packetLength :: Word16 }
  deriving (Eq, Show)

instance Storable PacketHeader where
  sizeOf _ = 4
  alignment _ = 2
  peek ptr = PacketHeader <$> peekByteOff ptr 0 <*> peekByteOff ptr 1 <*> peekByteOff ptr 2
  poke ptr (PacketHeader t f len) = do
    pokeByteOff ptr 0 t
    pokeByteOff ptr 1 f
    pokeByteOff ptr 2 len

headerOffsets :: (Int, Int, Int)
headerOffsets = (0, 1, 2)

main :: IO ()
main = print (sizeOf (PacketHeader 0 0 0), headerOffsets)
