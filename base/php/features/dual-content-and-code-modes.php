<?php
$items = ['Ada', 'Lin'];
?>
<h1>Members</h1>
<ul>
<?php foreach ($items as $item): ?>
  <li><?= htmlspecialchars($item, ENT_QUOTES, 'UTF-8') ?></li>
<?php endforeach; ?>
</ul>
