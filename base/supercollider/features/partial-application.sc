(
var formatTag = { |prefix, text| prefix ++ text };
var infoLog = formatTag.value("[info] ", _);
infoLog.value("ready").postln;
)
