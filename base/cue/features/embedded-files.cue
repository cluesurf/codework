// CUE embeds static data files into evaluation cleanly using @extern(embed) and @embed.
@extern(embed)
package app

import "strings"

_rawVersion: string @embed(version.txt, type=text)
version:     strings.TrimSpace(_rawVersion) // "1.4.0"
byteLength:  len(version)                   // 5
