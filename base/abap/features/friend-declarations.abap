CLASS lcl_auditor DEFINITION DEFERRED.

CLASS lcl_vault DEFINITION FINAL FRIENDS lcl_auditor.
  PUBLIC SECTION.
    METHODS constructor IMPORTING iv_secret_code TYPE i.
  PRIVATE SECTION.
    DATA mv_secret_code TYPE i.
ENDCLASS.

CLASS lcl_vault IMPLEMENTATION.
  METHOD constructor.
    mv_secret_code = iv_secret_code.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_auditor DEFINITION FINAL.
  PUBLIC SECTION.
    CLASS-METHODS audit_vault
      IMPORTING io_vault        TYPE REF TO lcl_vault
      RETURNING VALUE(rv_code)  TYPE i.
ENDCLASS.

CLASS lcl_auditor IMPLEMENTATION.
  METHOD audit_vault.
    " Allowed because lcl_vault declares lcl_auditor in FRIENDS.
    rv_code = io_vault->mv_secret_code.
  ENDMETHOD.
ENDCLASS.
