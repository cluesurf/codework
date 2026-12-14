def display_name($nickname):
  if $nickname == null then "guest" else $nickname end;

null as $nickname
| [display_name($nickname), display_name(""), display_name("Ada")]
