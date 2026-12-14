REPORT z_test.

PARAMETERS p_iter TYPE i DEFAULT 1.

START-OF-SELECTION.
  DATA lv_iters TYPE i.
  DATA lv_msg TYPE string.

  lv_iters = p_iter.
  IF lv_iters < 1.
    lv_iters = 1.
  ENDIF.

  DO lv_iters TIMES.
    lv_msg = zcl_codework=>hello_world( ).
  ENDDO.

  WRITE: / lv_msg.
