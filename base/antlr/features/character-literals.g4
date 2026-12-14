grammar CharLiterals;

charPair returns [int letterCode, int omegaCode]
    : letter=LETTER omega=OMEGA EOF
      { $letterCode = $letter.text.codePointAt(0);
        $omegaCode  = $omega.text.codePointAt(0); }
    ;

LETTER : 'A' ;
OMEGA  : '\u03A9' ;
WS     : [ \t\r\n]+ -> skip ;
