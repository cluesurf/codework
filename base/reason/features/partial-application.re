let formatTag = (prefix, text) => prefix ++ text;
let infoLog = formatTag("[info] ");

let () = {
  let line = infoLog("ready");
  assert(line == "[info] ready");
  print_endline(line);
};
