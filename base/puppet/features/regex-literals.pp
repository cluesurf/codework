$semver = /^\d+\.\d+\.\d+$/

$valid   = '1.4.2' =~ $semver
$invalid = 'v1.4'  =~ $semver
notice("valid=${valid}, invalid=${invalid}")
