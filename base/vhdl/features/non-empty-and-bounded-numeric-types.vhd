package bounded_numeric_demo is
    subtype percentage is integer range 0 to 100;
    function scale_score(p : percentage) return percentage;
    constant valid_score : percentage;
    -- scale_score(120) triggers a static or runtime subtype range constraint error.
end package bounded_numeric_demo;

package body bounded_numeric_demo is
    function scale_score(p : percentage) return percentage is
    begin
        return p;
    end function scale_score;

    constant valid_score : percentage := scale_score(75);
end package body bounded_numeric_demo;
