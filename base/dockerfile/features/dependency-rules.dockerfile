# syntax=docker/dockerfile:1
FROM alpine:3.20 AS summary
WORKDIR /work
COPY raw.csv ./
RUN awk -F, 'END {printf "{\"rows\":%d}\n", NR}' raw.csv > summary.json

FROM alpine:3.20 AS report
WORKDIR /work
COPY --from=summary /work/summary.json ./
RUN printf '<html><body>%s</body></html>\n' "$(cat summary.json)" > report.html
