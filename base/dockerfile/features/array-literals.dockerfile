FROM alpine:3.20
# JSON exec-form array literal passed directly without a shell
ENTRYPOINT ["sh", "-c", "echo $# $1 $5", "--"]
CMD ["2", "3", "5", "7", "11"]
