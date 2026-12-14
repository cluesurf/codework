FROM alpine:3.20
RUN total=$((6 * 7)) && echo "$total"
CMD ["sh", "-c", "echo $((6 * 7))"]
