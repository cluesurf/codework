module generic_types;
    class ListUtil #(type T = int);
        static function T first_or_default(input T items[], input T fallback);
            if (items.size() > 0) begin
                return items[0];
            end
            return fallback;
        endfunction
    endclass

    initial begin
        automatic int first_number = ListUtil #(int)::first_or_default('{10, 20}, 0);
        automatic string first_label = ListUtil #(string)::first_or_default('{}, "none");
        $display("%0d %s", first_number, first_label);
    end
endmodule
