{$items = ["Ada", "Lin"]}
<h1>Members</h1>
<ul>
  {foreach $items as $item}
    <li>{$item|escape}</li>
  {/foreach}
</ul>
