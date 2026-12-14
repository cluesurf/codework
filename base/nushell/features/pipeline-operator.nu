def normalize-name []: string -> string {
  str trim
  | split row " "
  | each {|word| $word | str capitalize }
  | str join " "
}

let formatted = (" ada lovelace " | normalize-name)
print $formatted
