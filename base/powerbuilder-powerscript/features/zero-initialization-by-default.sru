type s_metrics from structure
    long count
    double ratio
    boolean active
    string label
end type

public function boolean of_check_defaults ();
s_metrics lstr_m
RETURN (lstr_m.count = 0) AND (lstr_m.ratio = 0.0) AND (NOT lstr_m.active) AND (lstr_m.label = "")
end function
