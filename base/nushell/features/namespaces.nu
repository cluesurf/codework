module csv {
  export def format [items: list<string>]: nothing -> string {
    $items | str join ","
  }
}

module tsv {
  export def format [items: list<string>]: nothing -> string {
    $items | str join "\t"
  }
}

use csv
use tsv

print (csv format ["a", "b"])
print (tsv format ["a", "b"])
