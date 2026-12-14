# The Crystal compiler is written in Crystal and bootstraps itself:
# CRYSTAL=stage1/crystal make crystal # builds stage2
# CRYSTAL=stage2/crystal make crystal # builds stage3 matching stage2
puts "Crystal #{Crystal::VERSION} self-hosted compiler"
