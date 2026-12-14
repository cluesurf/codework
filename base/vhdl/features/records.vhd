package records_demo is
    type book_t is record
        title : string(1 to 4);
        pages : natural;
    end record book_t;

    function summarize(item : book_t) return string;
    constant sicp    : book_t := (title => "SICP", pages => 657);
    constant summary : string;
end package records_demo;

package body records_demo is
    function summarize(item : book_t) return string is
    begin
        return item.title & " (" & to_string(item.pages) & " pages)";
    end function summarize;

    constant summary : string := summarize(sicp);
end package body records_demo;
