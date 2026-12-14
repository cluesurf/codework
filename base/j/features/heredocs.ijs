NB. Raw heredoc blocks capture lines verbatim from 0 : 0 down to a standalone ')' line.
sql =: 0 : 0
SELECT id
FROM users
)

lines =: <;._2 sql
has_marker =: +./ 'SQL' E. sql
ok =: (lines -: 'SELECT id' ; 'FROM users') *. (has_marker = 0)
