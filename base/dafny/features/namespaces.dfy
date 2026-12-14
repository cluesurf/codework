module Csv {
  function Format(items: seq<string>): string
    decreases |items|
  {
    if |items| == 0 then ""
    else if |items| == 1 then items[0]
    else items[0] + "," + Format(items[1..])
  }
}

module Tsv {
  function Format(items: seq<string>): string
    decreases |items|
  {
    if |items| == 0 then ""
    else if |items| == 1 then items[0]
    else items[0] + "\t" + Format(items[1..])
  }
}

module MainApp {
  import Csv
  import Tsv

  method Main() {
    var c := Csv.Format(["a", "b"]);
    var t := Tsv.Format(["a", "b"]);
    assert c == "a,b" && t == "a\tb";
    print c, " | ", t, "\n";
  }
}
