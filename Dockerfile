# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:8000/openapi.json /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 800 /out 2>&1; echo; echo PROBE_END; exit 1'
