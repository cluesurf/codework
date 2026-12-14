namespace Csv
  def format (fields : List String) : String :=
    String.intercalate "," fields
end Csv

namespace Tsv
  def format (fields : List String) : String :=
    String.intercalate "\t" fields
end Tsv

def main : IO Unit := do
  IO.println (Csv.format ["a", "b"])
  IO.println (Tsv.format ["a", "b"])
