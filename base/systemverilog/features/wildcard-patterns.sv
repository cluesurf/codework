module wildcard_patterns;
    class Triple #(type T = int);
        typedef struct {
            T first;
            T second;
            T third;
        } value_t;

        static function T middle(value_t triple);
            case (triple) matches
                '{.*, .y, .*}: return y;
            endcase
        endfunction
    endclass

    initial begin
        automatic int middle_int = Triple #(int)::middle('{1, 42, 9});
        automatic string middle_text = Triple #(string)::middle('{"a", "b", "c"});
        $display("%0d %s", middle_int, middle_text);
    end
endmodule
