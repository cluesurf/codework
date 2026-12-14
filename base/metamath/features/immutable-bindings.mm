$( Constants and axioms cannot be reassigned once declared $)
$c int |- = != + port nextPort 1 8080 8081 9090 $.

port-const $a |- port = 8080 $.
next-port-def $a |- nextPort = ( port + 1 ) $.
next-port-val $a |- nextPort = 8081 $.

$( Re-declaring port or asserting port = 9090 is rejected or contradictory $)
port-fixed $a |- port != 9090 $.
