grammar FormatNamespaces;

@members {
    static class csv { static String format(String x) { return "\"" + x + "\""; } }
    static class tsv { static String format(String x) { return x + "\t"; } }
}

mainRule returns [String output]
    : ID EOF { $output = csv.format($ID.text) + "|" + tsv.format($ID.text); }
    ;

ID : [a-zA-Z]+ ;
WS : [ \t\r\n]+ -> skip ;
