public function string of_apollo_landing ();
date ld_landing = 1969-07-20
integer li_year, li_month, li_day

li_year = Year(ld_landing)
li_month = Month(ld_landing)
li_day = Day(ld_landing)
RETURN String(li_year) + "-" + String(li_month) + "-" + String(li_day)
end function
