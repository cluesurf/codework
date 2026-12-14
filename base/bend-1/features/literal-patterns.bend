def status_code_kind(index):
  switch index:
    case 0:
      return "ok"
    case 1:
      return "not found"
    case 2:
      return "server error"
    case _:
      return "other"

def http_label(code):
  if code == 200:
    return status_code_kind(0)
  elif code == 404:
    return status_code_kind(1)
  elif code == 500:
    return status_code_kind(2)
  else:
    return status_code_kind(3)

def main:
  return (http_label(200), http_label(404), http_label(500), http_label(418))
