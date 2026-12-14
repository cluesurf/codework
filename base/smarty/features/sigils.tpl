{* Smarty prefixes every template variable with the $ sigil *}
{$count = 2}
{$scores = [10, 20]}
{$meta = ['active' => 1]}
{$total = $count + ($scores|count)}
{$total}
