let
  formatTag = prefix: text: prefix + text;
  infoLog = formatTag "[info] ";
in
assert infoLog "ready" == "[info] ready";
{
  inherit formatTag infoLog;
  message = infoLog "ready";
}
