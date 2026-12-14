$( metamath-lsp / Yamma resolves hover signatures and go-to-definition for greet $)
$c str |- = ++ greet ( ) "Hello,_" $.
$v name $.
vname $f str name $.

$( Format a greeting string for ` name `. $)
greet-def $a |- greet ( name ) = ( "Hello,_" ++ name ) $.

greet-check $p |- greet ( name ) = ( "Hello,_" ++ name ) $= vname greet-def $.
