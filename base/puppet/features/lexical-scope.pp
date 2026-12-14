class scope_demo {
  $base = 10

  function add_base(Integer $x) >> Integer {
    $x + $scope_demo::base
  }

  $result = with(100) |$base| {
    add_base(5)
  }
  notice($result)
}
