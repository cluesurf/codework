.namespace csv
{
  .class public auto ansi sealed Formatter extends [System.Runtime]System.Object
  {
    .method public hidebysig static string Format(string x) cil managed
    {
      .maxstack 2
      ldarg.0
      ldstr ","
      call string [System.Runtime]System.String::Concat(string, string)
      ret
    }
  }
}

.namespace tsv
{
  .class public auto ansi sealed Formatter extends [System.Runtime]System.Object
  {
    .method public hidebysig static string Format(string x) cil managed
    {
      .maxstack 2
      ldarg.0
      ldstr "\t"
      call string [System.Runtime]System.String::Concat(string, string)
      ret
    }
  }
}
