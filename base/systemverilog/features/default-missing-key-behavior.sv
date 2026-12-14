module default_missing_key_behavior;
    initial begin
        automatic int counts[string] = '{default: 0};
        automatic string words[] = '{"apple", "pear", "apple"};
        foreach (words[index]) begin
            counts[words[index]] = counts[words[index]] + 1;
        end
        $display("apple=%0d pear=%0d banana=%0d",
                 counts["apple"], counts["pear"], counts["banana"]);
    end
endmodule
