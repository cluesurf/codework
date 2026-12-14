#!/usr/bin/env ijconsole
NB. J ignores a leading #! shebang line when executing a script file directly.
status =: 'ok'
ok =: status -: 'ok'
echo status
exit 0
