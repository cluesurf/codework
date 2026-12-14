xquery version "3.1";

declare namespace csv = "https://example.com/csv";
declare namespace tsv = "https://example.com/tsv";

declare function csv:format($fields as xs:string*) as xs:string {
  string-join($fields, ",")
};

declare function tsv:format($fields as xs:string*) as xs:string {
  string-join($fields, "&#9;")
};

(
  csv:format(("a", "b")),
  tsv:format(("a", "b"))
)
