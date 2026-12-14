|| Constant literal patterns match integers directly in equation heads
http_label :: num -> [char]
http_label 200 = "ok"
http_label 404 = "not found"
http_label 500 = "server error"
http_label _   = "other"

statuses :: [[char]]
statuses = map http_label [200, 404, 500, 418]
