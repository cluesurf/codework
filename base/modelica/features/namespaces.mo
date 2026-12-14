package csv
  function format
    input String value;
    output String row = value + ",";
  end format;
end csv;

package tsv
  function format
    input String value;
    output String row = value + "\t";
  end format;
end tsv;

model Main
  constant String commaRow = csv.format("item");
  constant String tabRow = tsv.format("item");
end Main;
