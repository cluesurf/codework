type s_meters from structure
    double value
end type

public function string of_walk_distance (double ad_meters);
// PowerScript widens integer 5 implicitly to double without a cast
RETURN String(Long(ad_meters)) + "m"
end function

integer li_steps = 5
string ls_walked = of_walk_distance(li_steps)
