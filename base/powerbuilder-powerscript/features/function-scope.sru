public function string of_pick_label (boolean ab_flag);
IF ab_flag THEN
    string ls_label
    ls_label = "enabled"
ELSE
    ls_label = "disabled"
END IF
// Local declarations remain in scope across the enclosing function
RETURN ls_label
end function
