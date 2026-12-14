# Pins exact provider versions and checksums in .terraform.lock.hcl
# Verify in CI with: terraform init -lockfile=readonly
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}
