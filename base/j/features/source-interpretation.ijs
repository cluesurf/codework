NB. Execute directly with jconsole source-interpretation.ijs (zero build artifacts).
target =: 'Ada'
greeting =: 'Hello, ' , target , '!'
echo greeting
ok =: greeting -: 'Hello, Ada!'
exit 0
