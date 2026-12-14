// `read` bakes file contents into the compiled output at compile time.
#let embedded-version = read("version.txt").trim()

#assert.eq(embedded-version, "1.4.0")
#assert.eq(embedded-version.len(), 5)
Version: #embedded-version
