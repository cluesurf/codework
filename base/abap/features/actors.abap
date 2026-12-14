" ABAP models actor-style message passing via isolated mailbox objects (or async RFC/AMC tasks).
CLASS lcl_counter_actor DEFINITION FINAL.
  PUBLIC SECTION.
    TYPES: BEGIN OF ENUM ty_msg STRUCTURE msg,
             inc,
             get,
           END OF ENUM ty_msg STRUCTURE msg.

    METHODS send
      IMPORTING iv_message TYPE ty_msg.

    METHODS ask_count
      RETURNING VALUE(rv_count) TYPE i.
  PRIVATE SECTION.
    DATA mt_mailbox TYPE STANDARD TABLE OF ty_msg WITH EMPTY KEY.
    DATA mv_count   TYPE i VALUE 0.
    METHODS drain_mailbox.
ENDCLASS.

CLASS lcl_counter_actor IMPLEMENTATION.
  METHOD send.
    APPEND iv_message TO mt_mailbox.
  ENDMETHOD.

  METHOD drain_mailbox.
    LOOP AT mt_mailbox INTO DATA(lv_msg).
      IF lv_msg = msg-inc.
        mv_count += 1.
      ENDIF.
    ENDLOOP.
    CLEAR mt_mailbox.
  ENDMETHOD.

  METHOD ask_count.
    drain_mailbox( ).
    rv_count = mv_count.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_actor_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS run_counter_actor
      RETURNING VALUE(rv_count) TYPE i.
ENDCLASS.

CLASS zcl_actor_demo IMPLEMENTATION.
  METHOD run_counter_actor.
    DATA(lo_actor) = NEW lcl_counter_actor( ).
    lo_actor->send( lcl_counter_actor=>msg-inc ).
    lo_actor->send( lcl_counter_actor=>msg-inc ).
    rv_count = lo_actor->ask_count( ).
  ENDMETHOD.
ENDCLASS.
