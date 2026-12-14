CLASS zcl_associative_arrays DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_entry,
             name  TYPE string,
             score TYPE i,
           END OF ty_entry,
           ty_scores TYPE HASHED TABLE OF ty_entry WITH UNIQUE KEY name.

    CLASS-METHODS lookup_updated_score
      IMPORTING iv_name          TYPE string
      RETURNING VALUE(rv_score)  TYPE i.
ENDCLASS.

CLASS zcl_associative_arrays IMPLEMENTATION.
  METHOD lookup_updated_score.
    DATA(lt_scores) = VALUE ty_scores(
      ( name = `ada` score = 95 )
      ( name = `lin` score = 88 )
      ( name = `sam` score = 91 ) ).

    lt_scores[ name = `lin` ]-score = 92.
    rv_score = lt_scores[ name = iv_name ]-score.
  ENDMETHOD.
ENDCLASS.
