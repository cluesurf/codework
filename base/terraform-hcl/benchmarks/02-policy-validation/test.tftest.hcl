run "valid_dev_service" {
  command = plan

  variables {
    service = {
      environment     = "dev"
      port            = 8080
      replicas        = 1
      run_as_non_root = true
      run_as_user     = 10001
      image_tag       = "v1.4.2"
    }
  }

  assert {
    condition     = output.validated_service.port == 8080
    error_message = "valid dev service should pass validation"
  }
}

run "valid_prod_service" {
  command = plan

  variables {
    service = {
      environment     = "prod"
      port            = 8443
      replicas        = 3
      run_as_non_root = true
      run_as_user     = 10001
      image_tag       = "v1.4.2"
    }
  }

  assert {
    condition     = output.validated_service.replicas == 3
    error_message = "valid prod service should pass validation"
  }
}

run "reject_invalid_port" {
  command = plan

  variables {
    service = {
      environment     = "prod"
      port            = 70000
      replicas        = 3
      run_as_non_root = true
      run_as_user     = 10001
      image_tag       = "v1.4.2"
    }
  }

  expect_failures = [var.service]
}

run "reject_prod_single_replica" {
  command = plan

  variables {
    service = {
      environment     = "prod"
      port            = 8080
      replicas        = 1
      run_as_non_root = true
      run_as_user     = 10001
      image_tag       = "v1.4.2"
    }
  }

  expect_failures = [var.service]
}

run "reject_root_user" {
  command = plan

  variables {
    service = {
      environment     = "prod"
      port            = 8080
      replicas        = 3
      run_as_non_root = true
      run_as_user     = 0
      image_tag       = "v1.4.2"
    }
  }

  expect_failures = [var.service]
}

run "reject_empty_image_tag" {
  command = plan

  variables {
    service = {
      environment     = "prod"
      port            = 8080
      replicas        = 3
      run_as_non_root = true
      run_as_user     = 10001
      image_tag       = ""
    }
  }

  expect_failures = [var.service]
}
