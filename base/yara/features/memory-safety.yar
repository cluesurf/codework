rule MemorySafeBufferScan
{
    condition:
        // Bounds-checked read-only slice inspection without manual pointers or GC
        filesize >= 4 and
        for all i in (0..3) : ( i < filesize and uint8(i) >= 0 )
}
