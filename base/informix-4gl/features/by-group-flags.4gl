REPORT dept_totals(dept, amount)
  DEFINE dept CHAR(10)
  DEFINE amount INTEGER
  DEFINE deptTotal INTEGER

  ORDER BY dept

  FORMAT
    BEFORE GROUP OF dept
      LET deptTotal = 0
    ON EVERY ROW
      LET deptTotal = deptTotal + amount
    AFTER GROUP OF dept
      PRINT dept CLIPPED, " ", deptTotal
END REPORT
