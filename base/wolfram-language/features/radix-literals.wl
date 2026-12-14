(* Base-N integer literals use base^^digits syntax *)
binaryValue = 2^^101010;
octalValue = 8^^52;
hexValue = 16^^2A;

Print[{binaryValue, octalValue, hexValue}];
Print[binaryValue === octalValue === hexValue]; (* True *)
