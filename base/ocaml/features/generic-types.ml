let first_or_default items fallback =
  match items with
  | first :: _ -> first
  | [] -> fallback

let first_number = first_or_default [10; 20] 0
let first_label = first_or_default [] "none"
