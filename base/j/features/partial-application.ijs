NB. The bond conjunction (&) fixes one argument of a dyadic verb into a monad.
format_tag =: 4 : 'x , y'
info_log =: '[info] '&format_tag

msg =: info_log 'ready'   NB. '[info] ready'
ok =: msg -: '[info] ready'
