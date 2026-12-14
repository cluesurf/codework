CLASS zcl_declarative_joins DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_person,
             id            TYPE i,
             name          TYPE string,
             department_id TYPE i,
           END OF ty_person,
           BEGIN OF ty_department,
             id   TYPE i,
             name TYPE string,
           END OF ty_department,
           BEGIN OF ty_joined,
             person_name     TYPE string,
             department_name TYPE string,
           END OF ty_joined,
           ty_joined_tab TYPE STANDARD TABLE OF ty_joined WITH EMPTY KEY.

    CLASS-METHODS inner_join
      RETURNING VALUE(rt_result) TYPE ty_joined_tab.
ENDCLASS.

CLASS zcl_declarative_joins IMPLEMENTATION.
  METHOD inner_join.
    DATA lt_people TYPE STANDARD TABLE OF ty_person WITH EMPTY KEY.
    DATA lt_departments TYPE STANDARD TABLE OF ty_department WITH EMPTY KEY.

    lt_people = VALUE #(
      ( id = 1 name = `Ada` department_id = 10 )
      ( id = 2 name = `Ben` department_id = 20 )
      ( id = 3 name = `Cam` department_id = 10 ) ).
    lt_departments = VALUE #(
      ( id = 10 name = `Eng` )
      ( id = 20 name = `Ops` ) ).

    SELECT p~name AS person_name, d~name AS department_name
      FROM @lt_people AS p
      INNER JOIN @lt_departments AS d
        ON p~department_id = d~id
      ORDER BY p~id
      INTO TABLE @rt_result.
  ENDMETHOD.
ENDCLASS.
