CLASS lcl_bank_account DEFINITION FINAL.
  PUBLIC SECTION.
    DATA mv_owner   TYPE string READ-ONLY.
    DATA mv_balance TYPE i      READ-ONLY.

    METHODS constructor
      IMPORTING iv_owner   TYPE string
                iv_balance TYPE i.

    METHODS deposit
      IMPORTING iv_amount         TYPE i
      RETURNING VALUE(rv_balance) TYPE i.
ENDCLASS.

CLASS lcl_bank_account IMPLEMENTATION.
  METHOD constructor.
    mv_owner = iv_owner.
    mv_balance = iv_balance.
  ENDMETHOD.

  METHOD deposit.
    mv_balance += iv_amount.
    rv_balance = mv_balance.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_classes_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_accounts
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_classes_demo IMPLEMENTATION.
  METHOD verify_accounts.
    DATA(lo_alice) = NEW lcl_bank_account( iv_owner = `Alice` iv_balance = 100 ).
    DATA(lo_bob) = NEW lcl_bank_account( iv_owner = `Bob` iv_balance = 20 ).
    DATA(lv_updated) = lo_alice->deposit( 50 ).
    rv_ok = xsdbool( lv_updated = 150 AND lo_bob->mv_balance = 20 ).
  ENDMETHOD.
ENDCLASS.
