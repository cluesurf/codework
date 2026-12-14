# Interactive tclsh session:
# % set x 21
# 21
# % expr {$x * 2}
# 42
set repl [interp create]
$repl eval {set x 21}
puts [$repl eval {expr {$x * 2}}]
interp delete $repl
