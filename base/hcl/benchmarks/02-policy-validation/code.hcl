policy "service_invariants" {
  min_tcp_port      = 1
  max_tcp_port      = 65535
  min_prod_replicas = 2
  require_non_root  = true
  require_image_tag = true
}

fixture "valid_dev" {
  expect_valid    = true
  environment     = "dev"
  port            = 8080
  replicas        = 1
  run_as_non_root = true
  run_as_user     = 10001
  image_tag       = "v1.4.2"
}

fixture "valid_prod" {
  expect_valid    = true
  environment     = "prod"
  port            = 8443
  replicas        = 3
  run_as_non_root = true
  run_as_user     = 10001
  image_tag       = "v1.4.2"
}

fixture "invalid_port_zero" {
  expect_valid    = false
  environment     = "prod"
  port            = 0
  replicas        = 3
  run_as_non_root = true
  run_as_user     = 10001
  image_tag       = "v1.4.2"
}

fixture "invalid_port_high" {
  expect_valid    = false
  environment     = "prod"
  port            = 70000
  replicas        = 3
  run_as_non_root = true
  run_as_user     = 10001
  image_tag       = "v1.4.2"
}

fixture "invalid_prod_replicas" {
  expect_valid    = false
  environment     = "prod"
  port            = 8080
  replicas        = 1
  run_as_non_root = true
  run_as_user     = 10001
  image_tag       = "v1.4.2"
}

fixture "invalid_root_user" {
  expect_valid    = false
  environment     = "prod"
  port            = 8080
  replicas        = 3
  run_as_non_root = true
  run_as_user     = 0
  image_tag       = "v1.4.2"
}

fixture "invalid_empty_tag" {
  expect_valid    = false
  environment     = "prod"
  port            = 8080
  replicas        = 3
  run_as_non_root = true
  run_as_user     = 10001
  image_tag       = ""
}
