function inspect_slot($slot) {
  if $slot =~ Integer {
    $slot + 5
  } else {
    $slot.length
  }
}

$num_result = inspect_slot(10)
$str_result = inspect_slot('ten')
