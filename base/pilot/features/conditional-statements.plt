R: Record numeric sign using conditioned PILOT statements
C: #N = -4
U: *RECORDSIGN
T: $LOG
E:
*RECORDSIGN
C(#N > 0): $LOG = "pos"
C(#N = 0): $LOG = "zero"
C(#N < 0): $LOG = "neg"
E:
