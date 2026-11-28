# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /out
RUN sh -c 'echo XBEGIN; head -c 1000 /out; echo; echo XEND; exit 1'
