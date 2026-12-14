* IBM Z HLASM folds symbol case across TotalCount, totalcount, and TOTALCOUNT
CASEFOLD CSECT
         L     2,TotalCount
         AHI   2,1
         ST    2,totalcount
         L     2,totalcount
         AHI   2,1
         ST    2,TOTALCOUNT
         L     15,TOTALCOUNT
         BR    14
TotalCount DC  F'0'
         END
