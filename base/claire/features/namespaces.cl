csv :: module(part_of = claire)
tsv :: module(part_of = claire)

begin(csv)
[format(x:string) : string -> x /+ ","]
end(csv)

begin(tsv)
[format(x:string) : string -> x /+ "\t"]
end(tsv)

[main() : void ->
  printf("~A | ~A\n", csv/format("Ada"), tsv/format("Ada"))]
