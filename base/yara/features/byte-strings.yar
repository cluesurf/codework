rule PngMagicByteString
{
    strings:
        $magic = { 50 4E 47 0A }
    condition:
        // Matches raw 4-octet sequence PNG + 0x0A
        $magic at 0 and !magic[1] == 4 and uint8(3) == 0x0A
}
