CLASS zcl_window_functions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_employee,
             name       TYPE string,
             department TYPE string,
             salary     TYPE i,
           END OF ty_employee,
           BEGIN OF ty_ranked,
             name       TYPE string,
             department TYPE string,
             salary     TYPE i,
             dept_rank  TYPE i,
           END OF ty_ranked,
           ty_ranked_tab TYPE STANDARD TABLE OF ty_ranked WITH EMPTY KEY.

    CLASS-METHODS rank_by_department
      RETURNING VALUE(rt_ranked) TYPE ty_ranked_tab.
ENDCLASS.

CLASS zcl_window_functions IMPLEMENTATION.
  METHOD rank_by_department.
    DATA lt_employees TYPE STANDARD TABLE OF ty_employee WITH EMPTY KEY.
    lt_employees = VALUE #(
      ( name = `Ada` department = `Eng` salary = 140 )
      ( name = `Cam` department = `Eng` salary = 110 )
      ( name = `Ben` department = `Ops` salary = 95 ) ).

    SELECT name,
           department,
           salary,
           RANK( ) OVER( PARTITION BY department ORDER BY salary DESCENDING ) AS dept_rank
      FROM @lt_employees AS e
      INTO TABLE @rt_ranked.
  ENDMETHOD.
ENDCLASS.
