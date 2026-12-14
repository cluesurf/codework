#!/bin/csh -f
# C shell @ bindings hold fixed-width native machine integers
@ small = 127
@ port = 65535
@ counter = 1000000000000
@ int8 = ( $small & 255 )
@ uint16 = ( $port & 65535 )
echo "int8=$int8 uint16=$uint16 counter=$counter"
