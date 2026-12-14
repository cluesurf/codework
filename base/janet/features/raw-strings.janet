# Backtick long strings keep backslashes verbatim with no escape processing.
(def raw-path `C:\users\ada\notes.txt`)

(print raw-path)
(print (string/has-prefix? "C:\\users" raw-path)) # true
