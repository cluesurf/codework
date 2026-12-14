CLASS zcl_outer_joins DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_department,
             id   TYPE i,
             name TYPE string,
           END OF ty_department,
           BEGIN OF ty_person,
             id            TYPE i,
             name          TYPE string,
             department_id TYPE i,
           END OF ty_person,
           BEGIN OF ty_row,
             department TYPE string,
             employee   TYPE string,
           END OF ty_row,
           ty_rows TYPE STANDARD TABLE OF ty_row WITH EMPTY KEY.

    CLASS-METHODS left_join
      RETURNING VALUE(rt_result) TYPE ty_rows.
ENDCLASS.

CLASS zcl_outer_joins IMPLEMENTATION.
  METHOD left_join.
    DATA lt_departments TYPE STANDARD TABLE OF ty_department WITH EMPTY KEY.
    DATA lt_people TYPE STANDARD TABLE OF ty_person WITH EMPTY KEY.

    lt_departments = VALUE #(
      ( id = 10 name = `Eng` )
      ( id = 20 name = `Ops` )
      ( id = 30 name = `Legal` ) ).
    lt_people = VALUE #(
      ( id = 1 name = `Ada` department_id = 10 )
      ( id = 2 name = `Ben` department_id = 20 ) ).

    SELECT d~name AS department, p~name AS employee
      FROM @lt_departments AS d
      LEFT OUTER JOIN @lt_people AS p
        ON d~id = p~department_id
      ORDER BY d~id
      INTO TABLE @rt_result.
  ENDMETHOD.
ENDCLASS.
