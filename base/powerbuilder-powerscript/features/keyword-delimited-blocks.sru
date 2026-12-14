public function string of_classify_sign (long al_n);
IF al_n > 0 THEN
    RETURN "positive"
ELSEIF al_n < 0 THEN
    RETURN "negative"
ELSE
    RETURN "zero"
END IF
end function
