CLASS zcl_call_by_value DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS add_ten_locally
      IMPORTING VALUE(iv_amount) TYPE i
      RETURNING VALUE(rv_result) TYPE i.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_call_by_value IMPLEMENTATION.
  METHOD add_ten_locally.
    iv_amount = iv_amount + 10.
    rv_result = iv_amount.
  ENDMETHOD.

  METHOD run_demo.
    DATA(lv_price) = 50.
    DATA(lv_updated) = add_ten_locally( lv_price ).
    rv_ok = xsdbool( lv_updated = 60 AND lv_price = 50 ).
  ENDMETHOD.
ENDCLASS.
