package variable_assignment_demo is
    function update_score return integer;
end package variable_assignment_demo;

package body variable_assignment_demo is
    function update_score return integer is
        variable score : integer := 10;
    begin
        score := score + 15;
        score := 40;
        return score;
    end function update_score;
end package body variable_assignment_demo;
