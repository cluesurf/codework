let http_label = match {
  200 => "ok",
  404 => "not_found",
  500 => "server_error",
  _ => "other",
}
in
{
  ok = http_label 200,
  not_found = http_label 404,
  other = http_label 418,
}
