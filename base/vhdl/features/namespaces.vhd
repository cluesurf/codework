package csv is
    function format(first, second : string) return string;
end package csv;

package body csv is
    function format(first, second : string) return string is
    begin
        return first & "," & second;
    end function format;
end package body csv;

package tsv is
    function format(first, second : string) return string;
end package tsv;

package body tsv is
    function format(first, second : string) return string is
    begin
        return first & HT & second;
    end function format;
end package body tsv;

package namespaces_usage is
    constant csv_row : string := work.csv.format("a", "b");
    constant tsv_row : string := work.tsv.format("a", "b");
end package namespaces_usage;
