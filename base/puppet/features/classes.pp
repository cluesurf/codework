define bank_account (
  String  $owner,
  Integer $balance = 0,
  Integer $deposit = 0,
) {
  $updated = $balance + $deposit
  notify { "${title}-balance":
    message => "${owner}: ${updated}",
  }
}

bank_account { 'ada':
  owner   => 'Ada',
  balance => 100,
  deposit => 50,
}

bank_account { 'lin':
  owner   => 'Lin',
  balance => 100,
}
