REPORT z_test.

PARAMETERS: p_file TYPE string LOWER CASE,
            p_iter TYPE i DEFAULT 1.

START-OF-SELECTION.
  DATA lv_line TYPE string.
  DATA lv_all TYPE string.
  DATA lt_tokens TYPE STANDARD TABLE OF string WITH EMPTY KEY.
  DATA lt_a TYPE zcl_codework=>ty_float_table.
  DATA lt_b TYPE zcl_codework=>ty_float_table.
  DATA lv_n TYPE i.
  DATA lv_total TYPE i.
  DATA lv_idx TYPE i.
  DATA lv_val TYPE f.
  DATA lv_iters TYPE i.
  DATA ls_res TYPE zcl_codework=>ty_matrix_summary.

  OPEN DATASET p_file FOR INPUT IN TEXT MODE ENCODING UTF-8.
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.
  DO.
    READ DATASET p_file INTO lv_line.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    lv_all = lv_all && ` ` && lv_line.
  ENDDO.
  CLOSE DATASET p_file.

  CONDENSE lv_all.
  SPLIT lv_all AT space INTO TABLE lt_tokens.

  lv_n = lt_tokens[ 1 ].
  lv_total = lv_n * lv_n.

  lv_idx = 1.
  WHILE lv_idx <= lv_total.
    lv_val = lt_tokens[ 1 + lv_idx ].
    APPEND lv_val TO lt_a.
    lv_idx = lv_idx + 1.
  ENDWHILE.

  lv_idx = 1.
  WHILE lv_idx <= lv_total.
    lv_val = lt_tokens[ 1 + lv_total + lv_idx ].
    APPEND lv_val TO lt_b.
    lv_idx = lv_idx + 1.
  ENDWHILE.

  lv_iters = p_iter.
  IF lv_iters < 1.
    lv_iters = 1.
  ENDIF.

  DO lv_iters TIMES.
    ls_res = zcl_codework=>multiply_matrices( iv_n = lv_n it_a = lt_a it_b = lt_b ).
  ENDDO.

  WRITE: / |size { ls_res-size }|.
  WRITE: / |trace { zcl_codework=>format_fixed6( ls_res-trace ) }|.
  WRITE: / |sum { zcl_codework=>format_fixed6( ls_res-sum ) }|.
  WRITE: / |corners { zcl_codework=>format_fixed6( ls_res-c00 ) } { zcl_codework=>format_fixed6( ls_res-cmid ) } { zcl_codework=>format_fixed6( ls_res-cnn ) }|.
