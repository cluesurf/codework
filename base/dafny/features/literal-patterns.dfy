function HttpLabel(code: int): string
{
  match code
  case 200 => "ok"
  case 404 => "not_found"
  case 500 => "server_error"
  case _ => "other"
}

method Main() {
  assert HttpLabel(200) == "ok";
  assert HttpLabel(404) == "not_found";
  assert HttpLabel(418) == "other";
  print HttpLabel(200), ", ", HttpLabel(404), ", ", HttpLabel(418), "\n";
}
