# $@ expands to the target; $^ expands to all prerequisites
out/app.txt: src/a.txt src/b.txt
	@mkdir -p $(dir $@)
	cat $^ > $@
