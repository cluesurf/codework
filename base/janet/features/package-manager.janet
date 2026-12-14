# Standard jpm package manifest (`project.janet`).
# Build cleanly with: jpm build
(declare-project
  :name "hello-demo"
  :description "Minimal Janet project built with jpm"
  :version "0.1.0")

(declare-executable
  :name "hello-demo"
  :entry "main.janet")
