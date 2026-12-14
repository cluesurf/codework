$sql = @'
SELECT id
FROM users
'@

$lines = $sql -split '\r?\n'
$lines.Count
$lines[0]
$lines[1]
$sql.Contains("'@")
