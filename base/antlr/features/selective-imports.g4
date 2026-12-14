grammar StatsConsumer;

@header {
    import static stats.MathOps.min;
    import static stats.MathOps.max;
}

bounds returns [int lo, int hi]
    : a=INT ',' b=INT EOF
      { $lo = min($a.int, $b.int); $hi = max($a.int, $b.int); }
    ;

INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
