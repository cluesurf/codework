use namespace Facebook\XHP\Core as x;
use type Facebook\XHP\HTML\{div, span};

function UserBadge(string $name, bool $active): x\node {
  $class = $active ? 'badge' : 'badge inactive';
  return <div class={$class}><span>{$name}</span></div>;
}

<<__EntryPoint>>
async function main(): Awaitable<void> {
  $badge = UserBadge('Ada', true);
  $html = await $badge->toStringAsync();
  echo $html . "\n";
}
