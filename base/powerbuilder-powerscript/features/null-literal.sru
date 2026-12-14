public function string of_display_name (string as_nickname);
IF IsNull(as_nickname) THEN
    RETURN "guest"
END IF
RETURN as_nickname
end function

string ls_nickname
SetNull(ls_nickname)
string ls_shown = of_display_name(ls_nickname)
