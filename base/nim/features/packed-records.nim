type
  Header = object
    tag: uint8
    id: uint32

  PackedHeader {.packed.} = object
    tag: uint8
    id: uint32

echo sizeof(Header)
echo sizeof(PackedHeader)
