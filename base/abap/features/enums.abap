CLASS zcl_enums DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ENUM ty_traffic_light STRUCTURE traffic_light,
             red,
             yellow,
             green,
           END OF ENUM ty_traffic_light STRUCTURE traffic_light.

    CLASS-METHODS next_light
      IMPORTING iv_light         TYPE ty_traffic_light
      RETURNING VALUE(rv_next)   TYPE ty_traffic_light.
ENDCLASS.

CLASS zcl_enums IMPLEMENTATION.
  METHOD next_light.
    rv_next = SWITCH ty_traffic_light( iv_light
      WHEN traffic_light-red    THEN traffic_light-green
      WHEN traffic_light-green  THEN traffic_light-yellow
      WHEN traffic_light-yellow THEN traffic_light-red ).
  ENDMETHOD.
ENDCLASS.
