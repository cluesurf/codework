EnableExplicit

Define fromBinary.i = %101010
Define fromHex.i = $2A
Define fromOctal.i = 5 * 8 + 2

Debug Bool(fromBinary = 42 And fromHex = 42 And fromOctal = 42)
