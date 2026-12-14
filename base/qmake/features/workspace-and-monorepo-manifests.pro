# Workspace manifest coordinating math-lib and app-bin subprojects
TEMPLATE = subdirs
CONFIG += ordered

SUBDIRS += \
    math-lib \
    app-bin

math-lib.file = packages/math-lib/math-lib.pro
app-bin.file = packages/app-bin/app-bin.pro
app-bin.depends = math-lib
