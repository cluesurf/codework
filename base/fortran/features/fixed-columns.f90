C     Fixed-form source: col 1 comment, cols 1-5 label, cols 7-72 code
C     Compile with: gfortran -ffixed-form fixed-columns.f90
      PROGRAM FIXED_COLUMNS
      IMPLICIT NONE
      INTEGER FIXED_FORM_TOTAL
      PRINT '(I0)', FIXED_FORM_TOTAL()
      END PROGRAM FIXED_COLUMNS

      INTEGER FUNCTION FIXED_FORM_TOTAL()
      IMPLICIT NONE
      INTEGER TOTAL
   10 TOTAL = 42
      FIXED_FORM_TOTAL = TOTAL
      END FUNCTION FIXED_FORM_TOTAL
