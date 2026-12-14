CLASS zcl_variable_assignment DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS compute_score
      RETURNING VALUE(rv_score) TYPE i.
ENDCLASS.

CLASS zcl_variable_assignment IMPLEMENTATION.
  METHOD compute_score.
    DATA lv_score TYPE i VALUE 10.
    lv_score = lv_score + 15.
    lv_score = 40.
    rv_score = lv_score.
  ENDMETHOD.
ENDCLASS.
