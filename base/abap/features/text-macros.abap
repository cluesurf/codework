REPORT z_text_macros.

DEFINE max_value.
  IF &1 > &2.
    &3 = &1.
  ELSE.
    &3 = &2.
  ENDIF.
END-OF-DEFINITION.

DATA lv_first  TYPE i.
DATA lv_second TYPE i.
DATA(lv_sum) = 3 + 4.

max_value 10 25 lv_first.
max_value lv_sum 6 lv_second.
ASSERT lv_first = 25 AND lv_second = 7.
