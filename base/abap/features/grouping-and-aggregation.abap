CLASS zcl_grouping DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_salary,
             department TYPE string,
             amount     TYPE i,
           END OF ty_salary,
           BEGIN OF ty_summary,
             department   TYPE string,
             headcount    TYPE i,
             total_salary TYPE i,
           END OF ty_summary,
           ty_summary_tab TYPE STANDARD TABLE OF ty_summary WITH EMPTY KEY.

    CLASS-METHODS department_totals
      RETURNING VALUE(rt_result) TYPE ty_summary_tab.
ENDCLASS.

CLASS zcl_grouping IMPLEMENTATION.
  METHOD department_totals.
    DATA lt_salaries TYPE STANDARD TABLE OF ty_salary WITH EMPTY KEY.
    lt_salaries = VALUE #(
      ( department = `Eng` amount = 100 )
      ( department = `Eng` amount = 140 )
      ( department = `Ops` amount = 90 )
      ( department = `Ops` amount = 110 ) ).

    SELECT department,
           COUNT( * ) AS headcount,
           SUM( amount ) AS total_salary
      FROM @lt_salaries AS s
      GROUP BY department
      HAVING SUM( amount ) > 200
      INTO TABLE @rt_result.
  ENDMETHOD.
ENDCLASS.
