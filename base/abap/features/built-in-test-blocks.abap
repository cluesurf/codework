CLASS zcl_math DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS add
      IMPORTING iv_a           TYPE i
                iv_b           TYPE i
      RETURNING VALUE(rv_sum)  TYPE i.
ENDCLASS.

CLASS zcl_math IMPLEMENTATION.
  METHOD add.
    rv_sum = iv_a + iv_b.
  ENDMETHOD.
ENDCLASS.

CLASS ltc_math DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS adds_integers FOR TESTING.
ENDCLASS.

CLASS ltc_math IMPLEMENTATION.
  METHOD adds_integers.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_math=>add( iv_a = 2 iv_b = 3 )
      exp = 5 ).
  ENDMETHOD.
ENDCLASS.
