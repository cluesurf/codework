{$radius = 2.5}
{$area = 3.141592653589793 * $radius * $radius}
{$inf = $smarty.const.INF}
{$nan = $smarty.const.NAN}
<p>area={$area}</p>
<p>inf={$inf}, nan_neq={if $nan != $nan}true{else}false{/if}</p>
