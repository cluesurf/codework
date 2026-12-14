// \uXXXX and \UXXXXXXXX decode BMP and astral Unicode scalar values directly.
import "strings"

badge:        "\u03BB \U0001F680"    // "λ 🚀"
scalarValues: strings.Runes(badge)   // [955, 32, 128640] -> [0x03BB, 0x0020, 0x1F680]
scalarCount:  len(scalarValues)      // 3
