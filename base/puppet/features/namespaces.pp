function csv::format(String $x) >> String {
  "${x},"
}

function tsv::format(String $x) >> String {
  "${x}\t"
}

$line_csv = csv::format('ada')
$line_tsv = tsv::format('ada')
