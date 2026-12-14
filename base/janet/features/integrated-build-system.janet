# Native jpm build configuration (`project.janet`).
# Compile target: jpm build
# Run executable: ./build/greet-cli
(declare-project
  :name "greet-cli"
  :description "CLI binary built by Janet's jpm toolchain"
  :version "0.1.0")

(declare-executable
  :name "greet-cli"
  :entry "src/main.janet")
