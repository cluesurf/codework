grammar IsoDate;

date returns [String formatted]
    : year=DIGITS '-' month=DIGITS '-' day=DIGITS EOF
      { $formatted = $month.text + "/" + $day.text + "/" + $year.text; }
    ;

DIGITS : [0-9]+ ;
