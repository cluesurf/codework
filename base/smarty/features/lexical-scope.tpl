{$base = 10}
{function name=addBase base=10}
  {$x + $base}
{/function}

{function name=caller}
  {$base = 100}
  {addBase x=5}
{/function}

{caller}
