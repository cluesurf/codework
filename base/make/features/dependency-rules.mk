report.html: summary.json
	@printf '<html><body>%s</body></html>\n' "$$(cat $<)" > $@

summary.json: raw.csv
	@printf '{"rows": %s}\n' "$$(wc -l < $<)" > $@
