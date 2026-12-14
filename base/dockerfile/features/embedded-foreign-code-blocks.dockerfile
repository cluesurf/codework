# syntax=docker/dockerfile:1
FROM python:3.12-alpine
ARG A=19
ARG B=23
RUN <<EOF
#!/usr/bin/env python3
import os
def add_fast(a, b):
    return a + b
print(add_fast(int(os.environ["A"]), int(os.environ["B"])))
EOF
