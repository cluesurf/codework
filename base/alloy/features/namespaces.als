module formats

// Separate Alloy modules qualify identically named functions by module path
open csv
open tsv

pred compareFormats[x: String] {
  some csv/format[x]
  some tsv/format[x]
  csv/format[x] != tsv/format[x]
}

run compareFormats for 3
