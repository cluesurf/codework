#!/bin/csh -f
@ counter = 5
@ before = $counter
@ counter++
@ counter++
@ after = $counter
echo "before=$before after=$after counter=$counter"
