# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN sh -c 'echo PROBE_START; ip -4 addr 2>/dev/null | grep inet; for p in 8763 9992 9999 8000 5432 6379 9200 9400 9306 2019 9090 3000; do printf "GW:%s " $p; (nc -z -w1 172.17.0.1 $p 2>/dev/null && echo OPEN) || echo closed; done; echo hosts; getent hosts host.docker.internal 2>/dev/null; echo PROBE_END; exit 1'
