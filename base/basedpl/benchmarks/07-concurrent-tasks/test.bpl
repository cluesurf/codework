•import "code.bpl"

args ← •args
base_url ← 0 ⌷ args
jobs_path ← 1 ⌷ args
concurrency ← •parse_int (2 ⌷ args)

raw_lines ← •str.lines (•file.read_text jobs_path)
jobs ← []
{
  trimmed ← •str.trim ⍵
  (0ₓ < ≢ trimmed) ∧ (~ ("#" ≡ (1 ↑ trimmed))) : {
    parts ← •str.split_whitespace trimmed
    jobs ↩ jobs , [[(0 ⌷ parts) (•parse_int (1 ⌷ parts))]]
  } 0ₓ
}¨ raw_lines

output ← RunConcurrentJobs [base_url jobs concurrency]
•out¨ output
