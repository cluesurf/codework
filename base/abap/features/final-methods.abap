CLASS lcl_token_issuer DEFINITION.
  PUBLIC SECTION.
    METHODS algorithm FINAL
      RETURNING VALUE(rv_alg) TYPE string.
    METHODS label
      RETURNING VALUE(rv_label) TYPE string.
ENDCLASS.

CLASS lcl_token_issuer IMPLEMENTATION.
  METHOD algorithm.
    rv_alg = `SHA-256`.
  ENDMETHOD.

  METHOD label.
    rv_label = `default`.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_custom_issuer DEFINITION INHERITING FROM lcl_token_issuer FINAL.
  PUBLIC SECTION.
    METHODS label REDEFINITION.
    " METHODS algorithm REDEFINITION. " Compile error: FINAL method cannot be redefined.
ENDCLASS.

CLASS lcl_custom_issuer IMPLEMENTATION.
  METHOD label.
    rv_label = `custom`.
  ENDMETHOD.
ENDCLASS.
