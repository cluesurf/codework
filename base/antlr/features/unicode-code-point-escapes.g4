grammar UnicodeBadge;

badge returns [String text]
    : LAMBDA SPACE ROCKET EOF
      { $text = $LAMBDA.text + " " + $ROCKET.text; }
    ;

LAMBDA : '\u03BB' ;
ROCKET : '\u{1F680}' ;
SPACE  : ' ' ;
