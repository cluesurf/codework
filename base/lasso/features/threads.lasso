<?lasso
local(slotA = thread_atomic(0))
local(slotB = thread_atomic(0))
local(doneA = thread_event)
local(doneB = thread_event)

split_thread => {
  #slotA->exchange(1 + 2 + 3)
  #doneA->signal
}
split_thread => {
  #slotB->exchange(4 + 5 + 6)
  #doneB->signal
}

#doneA->wait
#doneB->wait
stdoutnl(#slotA->value + #slotB->value)
?>
