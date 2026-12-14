raw_path <- r"(C:\users\ada\notes.txt)"

cat(raw_path, "\n", sep = "")
print(nchar(raw_path))
print(grepl(r"(\users\ada\)", raw_path, fixed = TRUE))
