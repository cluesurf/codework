COMPILE_OPT idl2

scores = [30L, 10L, 20L]
names = ['C', 'A', 'B']

order = SORT(scores)
PRINT, order
PRINT, scores[order]
PRINT, names[order]
END
