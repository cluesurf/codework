<?lasso
define csv::format(x::string)::string => '"' + #x + '"'
define tsv::format(x::string)::string => #x + '\t'

define main() => {
  stdoutnl(csv::format('ada'))
  stdoutnl(tsv::format('ada'))
}

main()
?>
