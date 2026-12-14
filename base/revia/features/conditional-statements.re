re 0.1 compact
unit @signs

fn @record_sign(%n: int, %log: list<text.utf8>) -> list<text.utf8> {
  mut %out = %log
  if %n > 0 {
    %out = list.push(%out, "pos")
  } else if %n == 0 {
    %out = list.push(%out, "zero")
  } else {
    %out = list.push(%out, "neg")
  }
  return %out
}
