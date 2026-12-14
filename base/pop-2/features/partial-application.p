comment Freeze the prefix argument with POP-2 partial application brackets;
function format_tag prefix text;
  prefix >< text
end;

vars info_log;
format_tag(% '[info] ' %) -> info_log;
info_log('ready') =>
