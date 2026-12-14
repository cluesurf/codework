$ports = {
  'http'  => 80,
  'https' => 443,
  'ssh'   => 22,
}

$https_port = $ports['https']
notice($https_port)
