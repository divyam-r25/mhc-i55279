# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/health?_cb=903153791 /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 1500 /out 2>&1; echo; echo PROBE_END; exit 1'
