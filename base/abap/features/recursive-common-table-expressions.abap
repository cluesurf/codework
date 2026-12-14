CLASS zcl_recursive_cte DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: ty_name TYPE c LENGTH 10,
           BEGIN OF ty_chain_row,
             employee TYPE ty_name,
             depth    TYPE i,
           END OF ty_chain_row,
           ty_chain TYPE STANDARD TABLE OF ty_chain_row WITH EMPTY KEY.

    CLASS-METHODS org_chain
      IMPORTING iv_root          TYPE ty_name
      RETURNING VALUE(rt_chain)  TYPE ty_chain.
ENDCLASS.

CLASS zcl_recursive_cte IMPLEMENTATION.
  METHOD org_chain.
    " ABAP SQL traverses recursive hierarchies via WITH CTEs and HIERARCHY().
    WITH
      +edges AS (
        SELECT manager, employee
          FROM zorg_edges
      ) WITH ASSOCIATIONS (
        JOIN TO ONE +edges AS _parent
          ON +edges~manager = _parent~employee
      )
      SELECT employee,
             hierarchy_level - 1 AS depth
        FROM HIERARCHY(
          SOURCE +edges
          CHILD TO PARENT ASSOCIATION _parent
          START WHERE employee = @iv_root
        )
        INTO TABLE @rt_chain.
  ENDMETHOD.
ENDCLASS.
