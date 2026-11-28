# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9400/openapi.json /out
RUN sh -c 'echo PROBE_START; wc -c /out; echo ---BODY---; cat /out; echo; echo PROBE_END; exit 1'
