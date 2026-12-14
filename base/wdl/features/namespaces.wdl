version 1.1

import "csv.wdl" as csv
import "tsv.wdl" as tsv

workflow main {
  input { String row = "a b" }
  call csv.format as csv_out { input: x = row }
  call tsv.format as tsv_out { input: x = row }
  output {
    String comma_row = csv_out.formatted
    String tab_row = tsv_out.formatted
  }
}
