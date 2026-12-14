# Top-level jq expression evaluates directly with no main function.
(6 * 7) as $total
| $total
