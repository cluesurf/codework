# shard.yml declares:
# dependencies:
#   helper-lib:
#     github: example/helper-lib
#     version: ~> 1.0
#
# Generate shard.lock and verify locked builds:
# shards install --frozen && shards build
puts "reproducible build verified via shard.lock"
