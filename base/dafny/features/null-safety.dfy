datatype Option<T> = None | Some(value: T)

function FindCity(code: string): Option<string>
{
  if code == "BKY" then Some("Berkeley") else None
}

function CityOrUnknown(code: string): string
{
  match FindCity(code)
  case Some(city) => city
  case None => "unknown"
}

method Main() {
  assert CityOrUnknown("BKY") == "Berkeley";
  assert CityOrUnknown("ZZZ") == "unknown";
  print CityOrUnknown("BKY"), ", ", CityOrUnknown("ZZZ"), "\n";
}
