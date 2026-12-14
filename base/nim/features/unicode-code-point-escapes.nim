import std/[sequtils, unicode]

let badge = "\u03BB \u{1F680}"
let scalars = badge.toRunes().mapIt(int32(it))

echo badge
echo scalars
