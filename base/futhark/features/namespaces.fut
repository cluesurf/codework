module csv = {
  def format (first: []u8) (second: []u8) : []u8 =
    first ++ "," ++ second
}

module tsv = {
  def format (first: []u8) (second: []u8) : []u8 =
    first ++ "\t" ++ second
}

entry main : ([]u8, []u8) =
  (csv.format "a" "b", tsv.format "a" "b")
