<?lasso
define Node => type {
  data public label::string, public next = null
  public onCreate(label::string) => { .label = #label }
}
local(head = Node('head'))
#head->next = Node('middle')
#head->next->next = Node('tail')
{
  local(orphanA = Node('a'))
  local(orphanB = Node('b'))
  #orphanA->next = #orphanB
  #orphanB->next = #orphanA
}()
stdoutnl(#head->label)
?>
