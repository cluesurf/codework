2 as $count
| [10, 20] as $scores
| { active: 1 } as $meta
| if $meta.active == 1 then
    $count + ($scores | length)
  else
    0
  end
