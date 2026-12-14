grammar RecursiveFactorial;

factorial[int n] returns [int val]
    : { $n <= 1 }?           { $val = 1; }
    | sub=factorial[$n - 1]  { $val = $n * $sub.val; }
    ;

start returns [int val]
    : res=factorial[5] EOF { $val = $res.val; }
    ;
