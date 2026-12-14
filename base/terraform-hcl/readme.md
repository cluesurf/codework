# Terraform HCL

Terraform HCL is a declarative infrastructure-as-code language built on HashiCorp Configuration Language with a typed expression engine, variable validation blocks, and an explicit directed acyclic resource dependency graph.

## Implementation notes

- Verified offline with native `terraform test` (also compatible with `tofu test`) using `command = plan` and zero external provider downloads.
- Each benchmark puts declarative variables, locals, validation rules, and `terraform_data` graph nodes in `code.tf` and assertions in `test.tftest.hcl`.
- Policy validation uses native variable `validation` blocks tested with both `assert` and `expect_failures`.
- The 3-stage build DAG models explicit resource ordering with built-in `terraform_data` nodes and `depends_on` edges.

## Trade-offs

- Native plan previews and explicit dependency edges catch structural configuration mistakes before provisioning.
- Static module syntax intentionally limits general control flow and requires careful state coordination when managing real cloud resources.
