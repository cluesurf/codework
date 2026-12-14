{* Smarty runs on PHP's memory-safe copy-on-write array runtime *}
{$values = [10, 20, 30]}
{$sum = 0}
{foreach $values as $v}
  {$sum = $sum + $v}
{/foreach}
{$values[] = 40}
{$sum}, {$values|count}
