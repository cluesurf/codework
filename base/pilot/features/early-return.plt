R: Exit *FIRSTEVEN immediately on first even value
C: #A1 = 3
C: #A2 = 8
C: #A3 = 10
U: *FIRSTEVEN
T: #FOUND
E:
*FIRSTEVEN
C: #FOUND = -1
C(#A1 % 2 = 0): #FOUND = #A1
E(#A1 % 2 = 0):
C(#A2 % 2 = 0): #FOUND = #A2
E(#A2 % 2 = 0):
C(#A3 % 2 = 0): #FOUND = #A3
E:
