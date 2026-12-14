# Dockerfile instruction keywords fold case identically
from alpine:3.20
Arg TOTALCOUNT=0
env TOTALCOUNT=1
ENV TOTALCOUNT=2
run echo "$TOTALCOUNT"
