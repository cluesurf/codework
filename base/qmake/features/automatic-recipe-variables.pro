TEMPLATE = aux

merge_app.target = out/app.txt
merge_app.depends = src/a.txt src/b.txt
merge_app.commands = cat $^ > $@

QMAKE_EXTRA_TARGETS += merge_app
PRE_TARGETDEPS += out/app.txt
