; MUMPS combines the ? pattern-match operator with $SELECT for exhaustive branching.
CLASSIFYSCORE(SCORE)
 QUIT $SELECT(SCORE?1"100":"perfect",SCORE?1(1"8",1"9")1N:"strong",SCORE?1(1"6",1"7")1N:"passing",1:"retry")

MAIN
 WRITE $$CLASSIFYSCORE(100),! ; perfect
 WRITE $$CLASSIFYSCORE(88),! ; strong
 WRITE $$CLASSIFYSCORE(65),! ; passing
 WRITE $$CLASSIFYSCORE(42),! ; retry
 QUIT
