module [FileReader, count_lines!]

# Untrusted code receives only an explicit read-only capability record;
# opening `/etc/passwd` or sockets is impossible without ambient authority.
FileReader : { read_text! : {} => Result Str Str }

count_lines! : FileReader => Result U64 Str
count_lines! = |reader|
    content = reader.read_text!({})?
    lines = Str.split_on(content, "\n")
    Ok(List.len(lines))
