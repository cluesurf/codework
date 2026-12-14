# Bootstrap fixpoint check for the self-hosted Agentica compiler:
#   stage1 build compiler/main.agc -o stage2
#   stage2 build compiler/main.agc -o stage3
#   cmp stage2 stage3
def check_fixpoint(stage2_hash: String, stage3_hash: String) -> Bool
  stage2_hash == stage3_hash
end

def main() -> Void
  puts(check_fixpoint("sha256:abc", "sha256:abc"))
end
