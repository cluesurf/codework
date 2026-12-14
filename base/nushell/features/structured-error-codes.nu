# Assigning `"abc"` to an `int` variable (`let count: int = "abc"`)
# reports the stable parse-time code `nu::parser::type_mismatch`.

# Runtime failures also expose structured codes in `catch`:
let diagnostic = try {
  "abc" | into int
} catch {|error_record|
  $error_record.json | from json | select code msg
}

print $diagnostic
