@0xc34c6a073f45091f;

annotation namespace(file, struct) :Text;

struct Csv $namespace("csv") {
  interface Formatter {
    format @0 (values :List(Text)) -> (output :Text);
  }
  const sampleOutput :Text = "a,b";
}

struct Tsv $namespace("tsv") {
  interface Formatter {
    format @0 (values :List(Text)) -> (output :Text);
  }
  const sampleOutput :Text = "a\tb";
}

using CsvFormat = Csv.Formatter;
using TsvFormat = Tsv.Formatter;

interface Main {
  run @0 (csv :CsvFormat, tsv :TsvFormat, row :List(Text)) -> (csvOut :Text, tsvOut :Text);
}
