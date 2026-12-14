public function string of_grade (long al_score);
CHOOSE CASE al_score
    CASE 90 TO 100
        RETURN "A"
    CASE 80 TO 89
        RETURN "B"
    CASE 0 TO 79
        RETURN "C"
    CASE ELSE
        RETURN "invalid"
END CHOOSE
end function
