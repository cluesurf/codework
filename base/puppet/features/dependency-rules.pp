file { '/var/data/raw.csv':
  ensure => file,
}

exec { 'build-summary':
  command => '/usr/local/bin/summarize /var/data/raw.csv /var/data/summary.json',
  creates => '/var/data/summary.json',
  require => File['/var/data/raw.csv'],
}

exec { 'build-report':
  command => '/usr/local/bin/render /var/data/summary.json /var/data/report.html',
  creates => '/var/data/report.html',
  require => Exec['build-summary'],
}
