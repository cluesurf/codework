library "result_types";
import Cpp library "<string>";

choice PortResult {
  Ok(i32),
  Err(String),
}

fn ParsePort(text: Cpp.std.string) -> PortResult {
  let length: i64 = text.size() as i64;
  if (length == 0) {
    return PortResult.Err("invalid port");
  }
  var parsed: i64 = 0;
  var index: i64 = 0;
  while (index < length) {
    let byte: i32 = text[index] as i32;
    if (byte < 48 or byte > 57) {
      return PortResult.Err("invalid port");
    }
    parsed = parsed * 10 + ((byte - 48) as i64);
    index += 1;
  }
  if (parsed < 1 or parsed > 65535) {
    return PortResult.Err("out of range");
  }
  return PortResult.Ok(parsed as i32);
}
