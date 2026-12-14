package csv;
    function automatic string format(input string items[]);
        string result = "";
        foreach (items[index]) begin
            if (index > 0) result = {result, ","};
            result = {result, items[index]};
        end
        return result;
    endfunction
endpackage

package tsv;
    function automatic string format(input string items[]);
        string result = "";
        foreach (items[index]) begin
            if (index > 0) result = {result, "\t"};
            result = {result, items[index]};
        end
        return result;
    endfunction
endpackage

module namespaces;
    initial begin
        $display("%s", csv::format('{"a", "b"}));
        $display("%s", tsv::format('{"a", "b"}));
    end
endmodule
