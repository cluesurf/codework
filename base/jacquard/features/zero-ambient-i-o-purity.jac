-- Empty effect row {} makes clock, filesystem, and env primitives unreachable
normalize_name : (Text) ->{} Text
normalize_name(s) = text.to-lower(text.trim(s))

clean = normalize_name(" Ada ")
