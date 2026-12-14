LOCAL DIMENSION items[5]
items[1] = 3
items[2] = -1
items[3] = 4
items[4] = -2
items[5] = 5

LOCAL i, total
total = 0
FOR i = 1 TO ALEN(items)
  IF items[i] < 0
    LOOP
  ENDIF
  total = total + items[i]
ENDFOR
? total  && 12
