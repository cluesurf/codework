#!/usr/bin/env rexx
/* Unix REXX interpreters ignore a leading #! shebang line */
parse source system_name invocation_kind script_path
if invocation_kind \= "" then
  say "ok"
exit 0
