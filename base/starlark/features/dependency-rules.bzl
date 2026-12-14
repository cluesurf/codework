def define_report_pipeline(name):
    native.genrule(
        name = name + "_summary",
        srcs = ["raw.csv"],
        outs = ["summary.json"],
        cmd = "python3 summarize.py $< > $@",
    )
    native.genrule(
        name = name + "_report",
        srcs = [":" + name + "_summary"],
        outs = ["report.html"],
        cmd = "python3 render_report.py $< > $@",
    )
