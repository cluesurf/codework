CLASS zcl_codework DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_word_entry,
             word  TYPE string,
             count TYPE int8,
           END OF ty_word_entry.

    TYPES ty_word_list TYPE STANDARD TABLE OF ty_word_entry WITH EMPTY KEY.

    TYPES: BEGIN OF ty_freq_result,
             entries      TYPE ty_word_list,
             total_words  TYPE int8,
             unique_words TYPE i,
           END OF ty_freq_result.

    CLASS-METHODS count_words
      IMPORTING iv_content       TYPE string
      RETURNING VALUE(rs_result) TYPE ty_freq_result.
ENDCLASS.

CLASS zcl_codework IMPLEMENTATION.
  METHOD count_words.
    TYPES ty_word_map TYPE HASHED TABLE OF ty_word_entry WITH UNIQUE KEY word.

    DATA lt_map TYPE ty_word_map.
    DATA ls_entry TYPE ty_word_entry.
    DATA lv_len TYPE i.
    DATA lv_i TYPE i.
    DATA lv_ch TYPE c LENGTH 1.
    DATA lv_cur TYPE string.
    DATA lv_pos TYPE i.
    CONSTANTS lc_upper TYPE c LENGTH 26 VALUE 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.
    CONSTANTS lc_lower TYPE c LENGTH 26 VALUE 'abcdefghijklmnopqrstuvwxyz'.

    CLEAR rs_result.
    lv_len = strlen( iv_content ).
    lv_i = 0.
    WHILE lv_i < lv_len.
      lv_ch = iv_content+lv_i(1).
      FIND FIRST OCCURRENCE OF lv_ch IN lc_upper MATCH OFFSET lv_pos.
      IF sy-subrc = 0.
        lv_cur = lv_cur && lc_lower+lv_pos(1).
      ELSE.
        FIND FIRST OCCURRENCE OF lv_ch IN lc_lower MATCH OFFSET lv_pos.
        IF sy-subrc = 0.
          lv_cur = lv_cur && lv_ch.
        ELSEIF strlen( lv_cur ) > 0.
          rs_result-total_words = rs_result-total_words + 1.
          READ TABLE lt_map ASSIGNING FIELD-SYMBOL(<ls_found>) WITH TABLE KEY word = lv_cur.
          IF sy-subrc = 0.
            <ls_found>-count = <ls_found>-count + 1.
          ELSE.
            ls_entry-word = lv_cur.
            ls_entry-count = 1.
            INSERT ls_entry INTO TABLE lt_map.
          ENDIF.
          CLEAR lv_cur.
        ENDIF.
      ENDIF.
      lv_i = lv_i + 1.
    ENDWHILE.

    IF strlen( lv_cur ) > 0.
      rs_result-total_words = rs_result-total_words + 1.
      READ TABLE lt_map ASSIGNING FIELD-SYMBOL(<ls_tail>) WITH TABLE KEY word = lv_cur.
      IF sy-subrc = 0.
        <ls_tail>-count = <ls_tail>-count + 1.
      ELSE.
        ls_entry-word = lv_cur.
        ls_entry-count = 1.
        INSERT ls_entry INTO TABLE lt_map.
      ENDIF.
    ENDIF.

    rs_result-entries = lt_map.
    SORT rs_result-entries BY count DESCENDING word ASCENDING.
    rs_result-unique_words = lines( rs_result-entries ).
  ENDMETHOD.
ENDCLASS.
