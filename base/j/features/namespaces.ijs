NB. Named locales isolate identically named verbs accessed via name_locale_ syntax.
cocurrent 'csv'
format =: 3 : '}. ; '','' ,each y'

cocurrent 'tsv'
format =: 3 : '}. ; (9 { a.) ,each y'

cocurrent 'base'
csv_line =: format_csv_ 'a' ; 'b'   NB. 'a,b'
tsv_line =: format_tsv_ 'a' ; 'b'   NB. 'a\tb'
ok =: (csv_line -: 'a,b') *. (tsv_line -: 'a' , (9 { a.) , 'b')
