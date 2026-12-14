package Csv;
    function String format(String x) = x + ",";
endpackage

package Tsv;
    function String format(String x) = x + "\t";
endpackage

package Main;
    import Csv::*;
    import Tsv::*;
    String rowCsv = Csv::format("ada");
    String rowTsv = Tsv::format("ada");
endpackage
