R: Jump directly to shared *CLEANUP label on failure
C: #OK1 = 1
C: #OK2 = 0
U: *PROCESS
E:
*PROCESS
J(#OK1 = 0): *CLEANUP
J(#OK2 = 0): *CLEANUP
T: Both steps succeeded
*CLEANUP
T: Cleanup complete
E:
