CLASS zcl_generic_types DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    " ABAP achieves generic routines via ANY / INDEX TABLE parameters and field symbols.
    CLASS-METHODS first_or_default
      IMPORTING it_items    TYPE INDEX TABLE
                iv_fallback TYPE any
      EXPORTING ev_result   TYPE any.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_generic_types IMPLEMENTATION.
  METHOD first_or_default.
    FIELD-SYMBOLS <ls_first> TYPE any.
    READ TABLE it_items INDEX 1 ASSIGNING <ls_first>.
    IF sy-subrc = 0.
      ev_result = <ls_first>.
    ELSE.
      ev_result = iv_fallback.
    ENDIF.
  ENDMETHOD.

  METHOD run_demo.
    DATA(lt_ints) = VALUE int4_table( ( 10 ) ( 20 ) ).
    DATA lt_empty TYPE string_table.
    DATA lv_num TYPE i.
    DATA lv_txt TYPE string.

    first_or_default( EXPORTING it_items = lt_ints iv_fallback = 0 IMPORTING ev_result = lv_num ).
    first_or_default( EXPORTING it_items = lt_empty iv_fallback = `none` IMPORTING ev_result = lv_txt ).
    rv_ok = xsdbool( lv_num = 10 AND lv_txt = `none` ).
  ENDMETHOD.
ENDCLASS.
