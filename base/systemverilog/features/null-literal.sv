module null_literal;
    class Nickname;
        string text;

        function new(string value);
            text = value;
        endfunction
    endclass

    function automatic string display_name(Nickname nickname);
        if (nickname == null) begin
            return "guest";
        end
        return nickname.text;
    endfunction

    initial begin
        automatic Nickname absent = null;
        automatic Nickname ada = new("Ada");
        $display("%s", display_name(absent));
        $display("%s", display_name(ada));
    end
endmodule
