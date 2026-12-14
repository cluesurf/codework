CLASS zcl_codework DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_float_table TYPE STANDARD TABLE OF f WITH EMPTY KEY.

    TYPES: BEGIN OF ty_matrix_summary,
             size  TYPE i,
             trace TYPE f,
             sum   TYPE f,
             c00   TYPE f,
             cmid  TYPE f,
             cnn   TYPE f,
           END OF ty_matrix_summary.

    CLASS-METHODS multiply_matrices
      IMPORTING iv_n             TYPE i
                it_a             TYPE ty_float_table
                it_b             TYPE ty_float_table
      RETURNING VALUE(rs_result) TYPE ty_matrix_summary.

    CLASS-METHODS format_fixed6
      IMPORTING iv_val        TYPE f
      RETURNING VALUE(rv_str) TYPE string.
ENDCLASS.

CLASS zcl_codework IMPLEMENTATION.
  METHOD multiply_matrices.
    DATA lt_c TYPE ty_float_table.
    DATA lv_total TYPE i.
    DATA lv_i TYPE i.
    DATA lv_j TYPE i.
    DATA lv_k TYPE i.
    DATA lv_row_i TYPE i.
    DATA lv_row_k TYPE i.
    DATA lv_mid TYPE i.
    DATA lv_aik TYPE f.

    lv_total = iv_n * iv_n.
    DO lv_total TIMES.
      APPEND 0 TO lt_c.
    ENDDO.

    lv_i = 0.
    WHILE lv_i < iv_n.
      lv_row_i = lv_i * iv_n.
      lv_k = 0.
      WHILE lv_k < iv_n.
        lv_aik = it_a[ lv_row_i + lv_k + 1 ].
        lv_row_k = lv_k * iv_n.
        lv_j = 0.
        WHILE lv_j < iv_n.
          lt_c[ lv_row_i + lv_j + 1 ] = lt_c[ lv_row_i + lv_j + 1 ] + lv_aik * it_b[ lv_row_k + lv_j + 1 ].
          lv_j = lv_j + 1.
        ENDWHILE.
        lv_k = lv_k + 1.
      ENDWHILE.
      lv_i = lv_i + 1.
    ENDWHILE.

    rs_result-size = iv_n.
    rs_result-trace = 0.
    rs_result-sum = 0.
    lv_i = 0.
    WHILE lv_i < iv_n.
      rs_result-trace = rs_result-trace + lt_c[ lv_i * iv_n + lv_i + 1 ].
      lv_row_i = lv_i * iv_n.
      lv_j = 0.
      WHILE lv_j < iv_n.
        rs_result-sum = rs_result-sum + lt_c[ lv_row_i + lv_j + 1 ].
        lv_j = lv_j + 1.
      ENDWHILE.
      lv_i = lv_i + 1.
    ENDWHILE.

    lv_mid = iv_n DIV 2.
    rs_result-c00 = lt_c[ 1 ].
    rs_result-cmid = lt_c[ lv_mid * iv_n + lv_mid + 1 ].
    rs_result-cnn = lt_c[ lv_total ].
  ENDMETHOD.

  METHOD format_fixed6.
    DATA lv_dec TYPE p LENGTH 16 DECIMALS 6.
    lv_dec = iv_val.
    rv_str = |{ lv_dec NUMBER = RAW }|.
  ENDMETHOD.
ENDCLASS.
