CLASS zcl_query_expressions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_employee,
             name       TYPE string,
             department TYPE string,
             salary     TYPE i,
           END OF ty_employee.

    CLASS-METHODS top_engineers
      RETURNING VALUE(rt_names) TYPE string_table.
ENDCLASS.

CLASS zcl_query_expressions IMPLEMENTATION.
  METHOD top_engineers.
    DATA lt_employees TYPE STANDARD TABLE OF ty_employee WITH EMPTY KEY.
    lt_employees = VALUE #(
      ( name = `Ada` department = `Eng` salary = 140 )
      ( name = `Ben` department = `Ops` salary = 95 )
      ( name = `Cam` department = `Eng` salary = 110 ) ).

    SELECT name
      FROM @lt_employees AS e
      WHERE department = 'Eng'
      ORDER BY salary DESCENDING
      INTO TABLE @rt_names.
  ENDMETHOD.
ENDCLASS.
