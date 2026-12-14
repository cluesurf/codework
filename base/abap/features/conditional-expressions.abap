CLASS zcl_cond_expr DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS classify
      IMPORTING iv_temp          TYPE i
      RETURNING VALUE(rv_tier)   TYPE string.
ENDCLASS.

CLASS zcl_cond_expr IMPLEMENTATION.
  METHOD classify.
    FINAL(lv_tier) = COND string(
      WHEN iv_temp >= 30 THEN `hot`
      WHEN iv_temp >= 15 THEN `mild`
      ELSE `cold` ).
    rv_tier = lv_tier.
  ENDMETHOD.
ENDCLASS.
