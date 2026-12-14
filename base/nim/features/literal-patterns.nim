proc httpLabel(code: int): string =
  case code
  of 200: "ok"
  of 404: "not_found"
  of 500: "server_error"
  else: "other"

echo httpLabel(200)
echo httpLabel(404)
echo httpLabel(418)
