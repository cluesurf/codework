class QueryBuilder
  -> @table = ""; @limit = 0
  set-table: (@table) ->
  set-limit: (@limit) ->
  build: -> "SELECT * FROM #{@table} LIMIT #{@limit}"

query = (new QueryBuilder
  ..set-table "users"
  ..set-limit 10).build!

console.log query
