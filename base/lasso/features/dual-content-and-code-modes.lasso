<?lasso local(items = array('Ada', 'Lin')) ?>
<h1>Team</h1>
<ul>
<?lasso with item in #items do => { ?>
  <li>[#item]</li>
<?lasso } ?>
</ul>
