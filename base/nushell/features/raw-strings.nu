let raw_path = 'C:\users\ada\notes.txt'
let extended_raw_path = r#'C:\users\ada\notes.txt'#

print $raw_path
print ($raw_path == $extended_raw_path)
