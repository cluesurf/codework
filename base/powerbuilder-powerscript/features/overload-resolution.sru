public function string of_describe (long al_value);
RETURN "int: " + String(al_value)
end function

public function string of_describe (string as_value);
RETURN "text: " + as_value
end function

public function string of_describe (long al_first, long al_second);
RETURN "pair: " + String(al_first + al_second)
end function
