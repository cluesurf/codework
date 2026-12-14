public function boolean of_check_greeting ();
string ls_greeting

ls_greeting = "Hello, ~"world~"~n"
RETURN (Pos(ls_greeting, "~"world~"") > 0) AND (Right(ls_greeting, 1) = "~n")
end function
