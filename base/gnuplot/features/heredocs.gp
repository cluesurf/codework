$sql << SQL
SELECT id
FROM users
SQL
do for [i = 1:|$sql|] {
    print $sql[i]
}
