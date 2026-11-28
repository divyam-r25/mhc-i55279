# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /out
RUN sh -c 'echo PROBE_START; head -c 14400 /out | tail -c 1800; echo; echo PROBE_END; exit 1'
