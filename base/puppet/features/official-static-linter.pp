# Checked with: puppet-lint lint_demo.pp
class lint_demo (Boolean $flag = true) {
  $temp = 5
  if $flag == true {
    notice('active')
  }
}
