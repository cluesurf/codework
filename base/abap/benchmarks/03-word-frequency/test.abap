REPORT z_test.

PARAMETERS: p_file TYPE string LOWER CASE,
            p_top  TYPE i DEFAULT 10,
            p_iter TYPE i DEFAULT 1.

START-OF-SELECTION.
  DATA lv_iters TYPE i.
  DATA lv_line TYPE string.
  DATA lv_content TYPE string.
  DATA ls_res TYPE zcl_codework=>ty_freq_result.
  DATA lv_limit TYPE i.
  DATA lv_idx TYPE i.

  OPEN DATASET p_file FOR INPUT IN TEXT MODE ENCODING UTF-8.
  IF sy-subrc = 0.
    DO.
      READ DATASET p_file INTO lv_line.
      IF sy-subrc <> 0.
        EXIT.
      ENDIF.
      lv_content = lv_content && lv_line && ` `.
    ENDDO.
    CLOSE DATASET p_file.
  ENDIF.

  lv_iters = p_iter.
  IF lv_iters < 1.
    lv_iters = 1.
  ENDIF.

  DO lv_iters TIMES.
    ls_res = zcl_codework=>count_words( lv_content ).
  ENDDO.

  lv_limit = nmin( val1 = p_top val2 = ls_res-unique_words ).
  lv_idx = 1.
  WHILE lv_idx <= lv_limit.
    DATA(ls_entry) = ls_res-entries[ lv_idx ].
    WRITE: / |{ ls_entry-word } { ls_entry-count }|.
    lv_idx = lv_idx + 1.
  ENDWHILE.

  WRITE: / |total { ls_res-total_words } unique { ls_res-unique_words }|.
