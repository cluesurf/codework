grammar ParsePositive;

parsePositive returns [int val]
    : num=SIGNED_INT EOF
      {
        int n = Integer.parseInt($num.text);
        if (n <= 0) throw new IllegalArgumentException("non-positive");
        $val = n;
      }
    ;
    catch [IllegalArgumentException ex] {
        $val = 0;
    }

SIGNED_INT : '-'? [0-9]+ ;
WS         : [ \t\r\n]+ -> skip ;
