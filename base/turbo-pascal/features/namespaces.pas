program NamespacesDemo;
uses
  Csv, Tsv;
var
  csvLine, tsvLine: string;
begin
  csvLine := Csv.Format('alpha', 'beta');
  tsvLine := Tsv.Format('alpha', 'beta');
  WriteLn(csvLine);
  WriteLn(tsvLine);
end.
