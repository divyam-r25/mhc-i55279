# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/dashboard?_cb=a2 /out
RUN sh -c 'echo PROBE_START; wc -c /out; head -c 30000 /out; echo; echo PROBE_END; exit 1'
