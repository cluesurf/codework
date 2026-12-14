10 as $slot
| ($slot + 5) as $sum
| "ten" as $slot
| ($slot | length) as $len
| { sum: $sum, length: $len }
