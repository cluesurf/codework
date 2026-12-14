# Project.toml:
# name = "hello-demo"
# uuid = "9f53d3d4-6e82-4a2b-9f9a-4b08d7b9c001"
# version = "0.1.0"
#
# Instantiate and test via Pkg:
# julia --project=. -e 'using Pkg; Pkg.instantiate(); Pkg.test()'

using Pkg

active_project = Pkg.project()
println("active manifest path -> ", basename(active_project.path))
