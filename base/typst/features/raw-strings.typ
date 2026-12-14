#let raw-path = `C:\users\ada\notes.txt`.text

#assert.eq(raw-path, "C:\\users\\ada\\notes.txt")
#assert(raw-path.contains(`\ada\`.text))
