package range_patterns_demo is
    subtype score_t is natural range 0 to 100;
    function grade(score : score_t) return character;
    constant grade_95 : character;
    constant grade_80 : character;
    constant grade_65 : character;
end package range_patterns_demo;

package body range_patterns_demo is
    function grade(score : score_t) return character is
    begin
        case score is
            when 90 to 100 => return 'A';
            when 80 to 89  => return 'B';
            when 0 to 79   => return 'C';
        end case;
    end function grade;

    constant grade_95 : character := grade(95);
    constant grade_80 : character := grade(80);
    constant grade_65 : character := grade(65);
end package body range_patterns_demo;
