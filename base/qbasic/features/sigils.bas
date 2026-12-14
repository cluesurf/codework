' QBasic uses trailing type sigils: % integer, & long, ! single, # double, $ string
DIM count%
DIM scores%(1 TO 2)
DIM active%
DIM tag$
count% = 2
scores%(1) = 10
scores%(2) = 20
active% = 1
tag$ = "active"
PRINT count% + (UBOUND(scores%) - LBOUND(scores%) + 1)
