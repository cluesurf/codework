<?lasso
local(employees = array(
  map('name' = 'Ada', 'dept' = 'Eng', 'salary' = 140),
  map('name' = 'Ben', 'dept' = 'Ops', 'salary' = 95),
  map('name' = 'Cam', 'dept' = 'Eng', 'salary' = 110)
))
local(names = (
  with emp in #employees
  where #emp->find('dept') == 'Eng'
  order by #emp->find('salary') descending
  select #emp->find('name')
)->asArray)
stdoutnl(#names)
?>
