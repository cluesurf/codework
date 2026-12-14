/* PARSE VAR splits a string into variables using literal template markers */
call split_record "Ada:Lovelace:1815"
call split_record "Alan:Turing:1912"
exit 0

split_record: procedure
  parse arg record
  parse var record first ":" last ":" year
  say first last year
  return
