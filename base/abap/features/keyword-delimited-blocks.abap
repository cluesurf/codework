CLASS zcl_keyword_blocks DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS classify_sign
      IMPORTING iv_n             TYPE i
      RETURNING VALUE(rv_result) TYPE string.
ENDCLASS.

CLASS zcl_keyword_blocks IMPLEMENTATION.
  METHOD classify_sign.
    IF iv_n > 0.
      rv_result = `positive`.
    ELSEIF iv_n < 0.
      rv_result = `negative`.
    ELSE.
      rv_result = `zero`.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
