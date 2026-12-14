# Full-line comment explaining the numeric build argument
FROM alpine:3.20
ARG N=21
# Multiply the build argument by 2 inside the image build step
RUN echo $((N * 2)) # Trailing shell comment on the calculation line
