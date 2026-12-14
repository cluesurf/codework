* IBM Z HLASM macro variable sigils (&) and s390x register sigils (%)
         MACRO
         SIGILDMO
&COUNT   SETA  2
&SCORES(1) SETA 10
&SCORES(2) SETA 20
&META    SETC  'active=1'
&TOTAL   SETA  &COUNT+N'&SCORES
         LA    15,&TOTAL
         MEND
SIGILS   CSECT
         SIGILDMO
         BR    14
         END
