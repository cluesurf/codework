CLASS zcl_function_scope DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS pick_label
      IMPORTING iv_flag          TYPE abap_bool
      RETURNING VALUE(rv_label)  TYPE string.
ENDCLASS.

CLASS zcl_function_scope IMPLEMENTATION.
  METHOD pick_label.
    IF iv_flag = abap_true.
      DATA(lv_label) = `ready`.
    ENDIF.
    " Inline DATA(...) declarations have full method scope in ABAP.
    rv_label = lv_label.
  ENDMETHOD.
ENDCLASS.
