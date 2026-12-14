CLASS zcl_internal_tables DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_order,
             id       TYPE i,
             customer TYPE string,
             amount   TYPE i,
           END OF ty_order,
           ty_orders TYPE HASHED TABLE OF ty_order
             WITH UNIQUE KEY id
             WITH NON-UNIQUE SORTED KEY by_customer COMPONENTS customer.

    CLASS-METHODS find_customer_orders
      IMPORTING iv_customer      TYPE string
      RETURNING VALUE(rt_result) TYPE ty_orders.
ENDCLASS.

CLASS zcl_internal_tables IMPLEMENTATION.
  METHOD find_customer_orders.
    DATA(lt_orders) = VALUE ty_orders(
      ( id = 1 customer = `Ada`  amount = 40 )
      ( id = 2 customer = `Maya` amount = 75 )
      ( id = 3 customer = `Maya` amount = 25 ) ).

    rt_result = FILTER #( lt_orders USING KEY by_customer WHERE customer = iv_customer ).
  ENDMETHOD.
ENDCLASS.
