// Single-quoted byte literals store raw octets rather than decoded Unicode text.
import "encoding/hex"

magic:      bytes & 'PNG\x0a'
byteCount:  len(magic)        // 4
hexEncoded: hex.Encode(magic) // "504e470a"
