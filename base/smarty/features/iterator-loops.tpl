{$words = ["ant", "bear", "cat"]}
{$total = 0}
{foreach $words as $word}
  {$total = $total + ($word|strlen)}
{/foreach}
{$total}
